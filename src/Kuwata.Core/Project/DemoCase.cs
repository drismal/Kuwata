using Kuwata.Core.Geometry;

namespace Kuwata.Core.Project;

public static class DemoCase
{
    public static KuwataProject Create()
    {
        var p = new KuwataProject
        {
            CaseName = "Synthetic demo - Учебный пример",
            Registration = RegistrationMode.AlreadyInArticulator
        };
        p.SetLandmark(Landmark.AspRight, new Vec3(17, 85, -42));
        p.SetLandmark(Landmark.LowerFirstMolarRight, new Vec3(25, 60, -36));
        p.SetLandmark(Landmark.MpspRight, new Vec3(27, 42, -33));
        p.SetLandmark(Landmark.AspLeft, new Vec3(-17, 85, -42));
        p.SetLandmark(Landmark.LowerFirstMolarLeft, new Vec3(-25, 60, -36));
        p.SetLandmark(Landmark.MpspLeft, new Vec3(-27, 42, -33));
        p.SetLandmark(Landmark.UpperIncisorTip, new Vec3(0, 92, -40));
        p.SetLandmark(Landmark.LowerIncisorTip, new Vec3(0, 90, -38));
        p.Manual.A1 = p.Manual.A2 = 40;
        return p;
    }
}
