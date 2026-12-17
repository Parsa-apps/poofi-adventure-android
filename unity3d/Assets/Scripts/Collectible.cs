using UnityEngine;
namespace Fandoqi.World {
public sealed class Collectible:MonoBehaviour {
 public IslandProgress progress;public int id;
 void Start(){if(progress.Collected(id))gameObject.SetActive(false);}
 void Update(){transform.Rotate(0,90*Time.deltaTime,0);}
 void OnTriggerEnter(Collider other){if(other.GetComponent<IslandPlayer>() && progress.Collect(id))gameObject.SetActive(false);}
}
}