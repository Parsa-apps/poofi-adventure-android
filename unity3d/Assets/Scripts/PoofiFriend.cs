using UnityEngine;
namespace Fandoqi.World {
public sealed class PoofiFriend:MonoBehaviour {
 public Transform player; public Transform visual;
 public bool Nearby=>player && (player.position-transform.position).sqrMagnitude<9;
 float greetingUntil;
 public bool Greeting=>Time.time<greetingUntil;
 public void Greet(){if(Nearby)greetingUntil=Time.time+4;}
 void Update(){if(!player||!visual)return;
 Vector3 d=player.position-transform.position;d.y=0;
 if(Nearby&&d.sqrMagnitude>.01f)visual.rotation=Quaternion.Slerp(visual.rotation,Quaternion.LookRotation(d),Time.deltaTime*6);
 visual.localPosition=Vector3.up*(Greeting?Mathf.Abs(Mathf.Sin(Time.time*9))*.23f:Mathf.Sin(Time.time*2)*.025f);
 }
}
