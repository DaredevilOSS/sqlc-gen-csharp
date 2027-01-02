using Microsoft.Data.SqlClient;
using MssqlAsyncEnumerableExampleGen;
using NUnit.Framework;
using System;
using System.Collections.Generic;
using System.Threading;
using System.Threading.Tasks;

namespace EndToEndTests;

[TestFixture]
public class MssqlAsyncEnumerableTester
{
    private QuerySql QuerySql { get; } = new(
        Environment.GetEnvironmentVariable(EndToEndCommon.MssqlConnectionStringEnv)!);

    [TearDown]
    public async Task EmptyTestsTable()
    {
        await QuerySql.DeleteAllAuthorsAsync();
    }

    private async Task SeedAuthors(QuerySql querySql)
    {
        await querySql.CreateAuthorAsync(new QuerySql.CreateAuthorArgs(1, "Bravo", "b"));
        await querySql.CreateAuthorAsync(new QuerySql.CreateAuthorArgs(2, "Alpha", null));
        await querySql.CreateAuthorAsync(new QuerySql.CreateAuthorArgs(3, "Charlie", "c"));
    }

    private static async Task<List<T>> ToListAsync<T>(IAsyncEnumerable<T> source)
    {
        var result = new List<T>();
        await foreach (var item in source)
            result.Add(item);
        return result;
    }

    [Test]
    public async Task TestListAuthorsStreamsRows()
    {
        await SeedAuthors(QuerySql);

        var actual = await ToListAsync(QuerySql.ListAuthorsAsync(new QuerySql.ListAuthorsArgs(Limit: 10, Offset: 0)));

        Assert.That(actual.ConvertAll(a => a.Name), Is.EqualTo(new[] { "Alpha", "Bravo", "Charlie" }));
        Assert.That(actual[0].Bio, Is.Null);
        Assert.That(actual[1].Bio, Is.EqualTo("b"));
    }

    [Test]
    public async Task TestListAuthorsEmpty()
    {
        var actual = await ToListAsync(QuerySql.ListAuthorsAsync(new QuerySql.ListAuthorsArgs(Limit: 10, Offset: 0)));
        Assert.That(actual, Is.Empty);
    }

    [Test]
    public async Task TestListAuthorsCanStopEarly()
    {
        await SeedAuthors(QuerySql);

        await foreach (var author in QuerySql.ListAuthorsAsync(new QuerySql.ListAuthorsArgs(Limit: 10, Offset: 0)))
        {
            Assert.That(author.Name, Is.EqualTo("Alpha"));
            break;
        }
    }

    [Test]
    public async Task TestListAuthorsInTransaction()
    {
        using var connection = new SqlConnection(
            Environment.GetEnvironmentVariable(EndToEndCommon.MssqlConnectionStringEnv)!);
        await connection.OpenAsync();
        using var transaction = connection.BeginTransaction();
        var transactionalQuerySql = QuerySql.WithTransaction(transaction);
        await SeedAuthors(transactionalQuerySql);

        var actual = await ToListAsync(transactionalQuerySql.ListAuthorsAsync(new QuerySql.ListAuthorsArgs(Limit: 10, Offset: 0)));

        Assert.That(actual, Has.Count.EqualTo(3));
        transaction.Rollback();
        Assert.That(await ToListAsync(QuerySql.ListAuthorsAsync(new QuerySql.ListAuthorsArgs(Limit: 10, Offset: 0))), Is.Empty);
    }

    [Test]
    public void TestOneHonoursCancellation()
    {
        using var cts = new CancellationTokenSource();
        cts.Cancel();
        Assert.CatchAsync<OperationCanceledException>(async () =>
            await QuerySql.GetAuthorAsync(new QuerySql.GetAuthorArgs("Alpha"), cts.Token));
    }

    [Test]
    public async Task TestListAuthorsHonoursCancellation()
    {
        await SeedAuthors(QuerySql);
        using var cts = new CancellationTokenSource();
        cts.Cancel();

        Assert.CatchAsync<OperationCanceledException>(async () =>
        {
            await foreach (var _ in QuerySql.ListAuthorsAsync(new QuerySql.ListAuthorsArgs(Limit: 10, Offset: 0), cts.Token)) { }
        });
    }
}