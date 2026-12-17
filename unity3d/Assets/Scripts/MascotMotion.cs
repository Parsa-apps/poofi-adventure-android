using UnityEngine;
namespace Fandoqi.World {
public sealed class MascotMotion:MonoBehaviour {
 public IslandPlayer player; public Transform leftFoot,rightFoot,tail,head;
 Vector3 leftBase,rightBase,headBase; Quaternion tailBase;
 float phase;
 void Start(){leftBase=leftFoot.localPosition;rightBase=rightFoot.localPosition;headBase=head.localPosition;tailBase=tail.localRotation;}
 void LateUpdate(){float moving=player.MoveAmount;phase+=Time.deltaTime*Mathf.Lerp(2,12,moving);
 float stride=Mathf.Sin(phase)*moving;leftFoot.localPosition=leftBase+new Vector3(0,Mathf.Max(0,stride)*.13f,stride*.18f);
 rightFoot.localPosition=rightBase+new Vector3(0,Mathf.Max(0,-stride)*.13f,-stride*.18f);
 head.localPosition=headBase+Vector3.up*(Mathf.Sin(phase*2)*.025f*moving+Mathf.Sin(Time.time*2)*.015f);
 tail.localRotation=tailBase*Quaternion.Euler(0,Mathf.Sin(phase)*Mathf.Lerp(6,20,moving),Mathf.Cos(phase)*5);
 }
}
}