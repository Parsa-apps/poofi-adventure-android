using UnityEngine;
namespace Fandoqi.World {
public sealed class IslandProgress:MonoBehaviour {
 public int Stars {get;private set;} public bool Finished {get;private set;}
 public int Goal=10;
 void Awake(){Stars=Mathf.Clamp(PlayerPrefs.GetInt("island.stars",0),0,Goal);Finished=PlayerPrefs.GetInt("island.finished",0)==1;}
 public bool Collect(int id){if(id<0||id>=Goal||PlayerPrefs.GetInt("island.star."+id,0)==1)return false;PlayerPrefs.SetInt("island.star."+id,1);Stars=Mathf.Min(Goal,Stars+1);PlayerPrefs.SetInt("island.stars",Stars);PlayerPrefs.Save();return true;}
 public bool Collected(int id)=>PlayerPrefs.GetInt("island.star."+id,0)==1;
 public void ReturnHome(){if(Stars<Goal)return;Finished=true;PlayerPrefs.SetInt("island.finished",1);PlayerPrefs.Save();}
}
}