using UnityEngine;
namespace Fandoqi.World {
public sealed class HomeGoal:MonoBehaviour{
 public IslandProgress progress;
 void OnTriggerEnter(Collider other){if(other.GetComponent<IslandPlayer>())progress.ReturnHome();}
}
}