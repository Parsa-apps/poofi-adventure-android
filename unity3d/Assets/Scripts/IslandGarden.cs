using UnityEngine;
namespace Fandoqi.World {
public sealed class IslandGarden:MonoBehaviour {
 public IslandProgress progress; public Transform player; public Transform plant;
 public float radius=2.5f;
 public int Stage{get;private set;}
 public bool Nearby=>player && (player.position-transform.position).sqrMagnitude<radius*radius;
 void Start(){Stage=Mathf.Clamp(PlayerPrefs.GetInt("island.garden.stage",0),0,3);Apply();}
 public void Tend(){if(!Nearby||Stage>=3)return;Stage++;PlayerPrefs.SetInt("island.garden.stage",Stage);PlayerPrefs.Save();Apply();}
 void Apply(){if(plant)plant.localScale=Vector3.one*Mathf.Lerp(.12f,1f,Stage/3f);}
}
}