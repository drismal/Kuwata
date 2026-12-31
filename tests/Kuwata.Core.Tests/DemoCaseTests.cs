using Kuwata.Core.Project;

namespace Kuwata.Core.Tests;

public class DemoCaseTests
{
    [Fact]
    public void DemoRoundTripsWithoutScanFiles()
    {
        var path = Path.Combine(Path.GetTempPath(), $"{Guid.NewGuid():N}.kwp");
        try
        {
            ProjectFile.Save(DemoCase.Create(), path);
            var p = ProjectFile.Load(path);
            Assert.Empty(p.Meshes);
            var r = CaseCalculator.Compute(p);
            Assert.Empty(r.Errors);
            Assert.NotNull(r.Scheme);
            Assert.Equal(45, r.A3.Value!.Value, 6);
            Assert.Equal(20, r.Angles!.Right.WorkingSlope, 6);
            Assert.Equal(42.5, r.Angles.Right.BalancingSlope, 6);
            Assert.Equal(45, r.Angles.Right.ProtrusiveSlope, 6);
            Assert.Equal(117.5, r.Angles.Right.DeploymentAngle, 6);
        }
        finally { File.Delete(path); }
    }
}
