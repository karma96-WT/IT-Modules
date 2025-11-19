#include <stdio.h>
#include <stdlib.h>

typedef struct Node
{
    int data;
    struct Node *link;
} Node;

void Create_Link_List(Node **q, int num)
{
    Node *temp;
    if (*q == NULL)
    {
        temp = (Node *)malloc(sizeof(Node));
        temp->data = num;
        temp->link = NULL;
        *q = temp;
    }
    else
    {
        temp = *q;
        while (temp->link != NULL)
        {
            temp = temp->link;
        }

        Node *newNode = (Node *)malloc(sizeof(Node));
        newNode->data = num;
        newNode->link = NULL;
        temp->link = newNode;
    }
}

void Display(Node *q)
{
    if (q == NULL)
    {
        printf("The list is empty.\n");
        return;
    }

    while (q != NULL)
    {
        printf("%d ", q->data);
        q = q->link;
    }
    printf("\n");
}

void Find_Largest(Node **q)
{
    if (*q == NULL)
    {
        printf("The list is empty.\n");
        return;
    }

    int Max = 0;
    Node *temp = *q;

    while (temp != NULL)
    {
        if (temp->data > Max)
        {
            Max = temp->data;
        }
        temp = temp->link;
    }

    printf("Largest number is %d\n", Max);
}

int main()
{
    Node *head = NULL;
    int n, num;

    printf("Enter the number of nodes: ");
    scanf("%d", &n);

    for (int i = 0; i < n; i++)
    {
        printf("Enter data for node %d: ", i + 1);
        scanf("%d", &num);
        Create_Link_List(&head, num);
    }

    Find_Largest(&head);
    printf("Linked List: ");
    Display(head);

    Node *temp;
    while (head != NULL)
    {
        temp = head;
        head = head->link;
        free(temp);
    }
    return 0;
}
