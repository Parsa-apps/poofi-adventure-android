using UnityEditor;
using UnityEditor.Build.Reporting;
using System.IO;
namespace Fandoqi.Editor {
public static class AndroidPrototypeBuild {
 [MenuItem("Fandoqi/Build Android prototype")]
 public static void Build(){const string scene="Assets/Scenes/Island.unity";IslandSceneBuilder.Build();if(!File.Exists(scene))throw new System.Exception("Scene generation failed");string output="Builds/FandoqiWorld3D.apk";var args=System.Environment.GetCommandLineArgs();for(int i=0;i<args.Length-1;i++){if(args[i]=="-customBuildPath")output=args[i+1];}if(!output.EndsWith(".apk",System.StringComparison.OrdinalIgnoreCase))output=Path.Combine(output,"FandoqiWorld3D.apk");Directory.CreateDirectory(Path.GetDirectoryName(Path.GetFullPath(output)));
 PlayerSettings.productName="Fandoqi World 3D";PlayerSettings.companyName="Parsa-apps";
 PlayerSettings.SetApplicationIdentifier(UnityEditor.Build.NamedBuildTarget.Android,"ir.parsa.fandoqi.world3d");
 PlayerSettings.defaultInterfaceOrientation=UnityEngine.UIOrientation.LandscapeLeft;
 PlayerSettings.Android.minSdkVersion=AndroidSdkVersions.AndroidApiLevel23;
 var report=BuildPipeline.BuildPlayer(new BuildPlayerOptions{scenes=new[]{scene},locationPathName=output,target=BuildTarget.Android,options=BuildOptions.None});
 if(report.summary.result!=BuildResult.Succeeded)throw new System.Exception("Android build failed: "+report.summary.result);
 }
}
}