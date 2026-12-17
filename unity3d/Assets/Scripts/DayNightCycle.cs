using UnityEngine;
namespace Fandoqi.World {
public sealed class DayNightCycle:MonoBehaviour {
 public Light sun; public Camera worldCamera; public float cycleSeconds=240;
 float phase=.25f;
 void Update(){phase=Mathf.Repeat(phase+Time.deltaTime/Mathf.Max(60,cycleSeconds),1);
 float daylight=Mathf.Clamp01(Mathf.Sin(phase*Mathf.PI*2)*.85f+.25f);
 Color sky=Color.Lerp(new Color(.12f,.18f,.34f),new Color(.66f,.84f,.92f),daylight);
 sun.transform.rotation=Quaternion.Euler(phase*360-20,-35,0);sun.intensity=Mathf.Lerp(.18f,1.25f,daylight);
 sun.color=Color.Lerp(new Color(.67f,.78f,1),new Color(1,.95f,.81f),daylight);
 RenderSettings.ambientLight=Color.Lerp(new Color(.29f,.33f,.49f),new Color(.7f,.73f,.75f),daylight);
 RenderSettings.fogColor=sky;worldCamera.backgroundColor=sky;
 }
}
