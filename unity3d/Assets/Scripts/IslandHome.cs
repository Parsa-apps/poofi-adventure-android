using UnityEngine;
namespace Fandoqi.World {
public sealed class IslandHome:MonoBehaviour {
 public IslandPlayer player; public Vector3 entrance=new Vector3(0,0.2f,6.6f);
 public Vector3 interior=new Vector3(0,.2f,9f);
 public bool Inside{get;private set;}
 public bool Nearby=>player&&(player.transform.position-entrance).sqrMagnitude<5;
 public void Toggle(){if(!player)return;if(Inside){player.Teleport(entrance);Inside=false;}else if(Nearby){player.Teleport(interior);Inside=true;}}
 void Update(){if(Inside&&Vector3.Distance(player.transform.position,interior)>3.5f)Inside=false;}
}
