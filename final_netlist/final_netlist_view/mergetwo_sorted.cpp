#include <iostream>
using namespace std;
class Node
{
public:
    int data;
    Node* next;
    // constructor built
Node(int data){
    this-> data = data;
    this->  next = NULL;
}


};
void insertattail(Node* &tail, int data){
    Node* temp = new Node(data);
    tail-> next=temp;
    tail = tail-> next;

}
void print(Node* &head){
    Node* temp =head;
    while(temp != NULL) {
     cout << temp-> data << " ";
 temp = temp-> next;
    } 
    cout << endl;
} 
Node* mergesorted(Node* &head1,Node* &head2){
    Node* head=head1;
    Node* pointr1=head1;
    Node* pointr2=head2;
if(pointr1->data>pointr2->data){
    
}
}
int main(){
    
Node* node1 = new Node(2);
Node* head = node1;
Node* tail = node1;

insertattail(tail, 4);
insertattail(tail,9);
insertattail(tail, 23);
insertattail(tail,34);
insertattail(tail, 35);
insertattail(tail,35);
insertattail(tail, 38);
insertattail(tail,89);
print(head);
Node* node2 = new Node(2);
Node* head2 = node2;
Node* tail2 = node2;
insertattail(tail2, 4);
insertattail(tail2, 6);
insertattail(tail2, 6);
insertattail(tail2, 7);
insertattail(tail2, 76);
insertattail(tail2, 633);
print(head2);
if(head->data<head2->data){
head=mergesorted(head,head2);}
else{head=mergesorted(head2,head);}
return 0;
}
0