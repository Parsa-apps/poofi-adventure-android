using UnityEngine;
namespace Fandoqi.World {
public sealed class FollowCamera:MonoBehaviour{
 public Transform target; public Vector3 offset=new Vector3(0,8,-10);
 void LateUpdate(){if(!target)return;transform.position=Vector3.Lerp(transform.position,target.position+offset,1-Mathf.Exp(-8*Time.deltaTime));transform.LookAt(target.position+Vector3.up);}
}
}