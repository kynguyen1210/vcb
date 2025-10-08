
     $j(document).ready(function () {
         $j(".account").click(function () {
             var X = $j(this).attr('id');

             if (X == 1) {
                 $j(".submenu").hide();
                 $j(this).attr('id', '0');
             }
             else {

                 $j(".submenu").show();
                 $j(this).attr('id', '1');
             }

         });

         //Mouseup textarea false
         $j(".submenu").mouseup(function () {
             return false
         });
         $j(".account").mouseup(function () {
             return false
         });


         //Textarea without editing.
         $j(document).mouseup(function () {
             $j(".submenu").hide();
             $j(".account").attr('id', '');
         });

     });
