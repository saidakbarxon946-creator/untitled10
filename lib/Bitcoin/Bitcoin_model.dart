void main(){
  Book book1=Book(,
  )

}

class Book{
   String name;
   String autherName;
   int count;

   Book (this.name, this.autherName, this.count);

   void bookInfo(){
     pirnt("Book name is $name");
     pirnt("Book auther is $autherName");
     pirnt("Book list count $count");
   }

   bool operator ==(Object other) {
     return other is Book &&
     name == other.name&&
     count == other.count&&
     autherName == other.autherName;
   }
}