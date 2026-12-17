using UnityEditor;
using UnityEditor.Build.Reporting;
using System.IO;
namespace Fandoqi.Editor {
public static class AndroidPrototypeBuild {
 [MenuItem("Fandoqi/Build Android prototype")]
 public static void Build(){const string scene="Assets/Scenes/Island.unity";if(!File.Exists(scene)){UnityEngine.Debug.LogError("Create prototype scene first.");return;}Directory.CreateDirectory("Builds");
 PlayerSettings.productName="Fandoqi World 3D";PlayerSettings.companyName="Parsa-apps";
 PlayerSettings.SetApplicationIdentifier(UnityEditor.Build.NamedBuildTarget.Android,"ir.parsa.fandoqi.world3d");
 PlayerSettings.defaultInterfaceOrientation=UnityEngine.UIOrientation.LandscapeLeft;
 PlayerSettings.Android.minSdkVersion=AndroidSdkVersions.AndroidApiLevel23;
 var report=BuildPipeline.BuildPlayer(new BuildPlayerOptions{scenes=new[]{scene},locationPathName="Builds/FandoqiWorld3D.apk",target=BuildTarget.Android,options=BuildOptions.None});
 if(report.summary.result!=BuildResult.Succeeded)throw new System.Exception("Android build failed: "+report.summary.result);
 }
}
}