using {std.demo as db} from '../db/students';

service studentsrv{
    @odata.draft.enabled
    entity Student as select from db.Students_Registry;
    entity Dept as select from db.Department;
}

annotate studentsrv.Student with @(
       UI:{
          LineItem  : [
            {
            $Type : 'UI.DataField',
             Value : NAME
            },
            {
                $Type : 'UI.DataField',
                Value : EMAIL_ID
            },
            {
              $Type : 'UI. DataField',
               Value : address 
            }    
          ]
       },
     UI.FieldGroup #Dimensions : {
    $Type : 'UI.FieldGroupType',
    Label : 'Dimensions',

    Data : [

        {
            $Type : 'UI.DataField',
            Value : NAME,
            Label : 'Name',
        },
        {
            $Type : 'UI.DataField',
            Value : EMAIL_ID,
            Label : 'E Mail',
        },
        {
            $Type : 'UI.DataField',
            Value : address,
            Label : 'Address',
        }]

        
     },


    UI.FieldGroup #GeneralData : {
    $Type : 'UI.FieldGroupType',
    Label : 'General Data',

    Data : [

        {
            $Type : 'UI.DataField',
            Value : modifiedBy
        },
        {
            $Type : 'UI.DataField',
            Value : modifiedAt
        },
        {
            $Type : 'UI.DataField',
            Value : createdBy

        },
         {
            $Type : 'UI.DataField',
            Value : createdAt
        }]
        
    }  ,



       UI.Facets : [
    {
        $Type : 'UI.ReferenceFacet', 
        Label : 'Dimensions',
        Target : '@UI.FieldGroup#Dimensions'
    },

    {
        $Type : 'UI.ReferenceFacet', 
        Label : 'GeneralData',
        Target : '@UI.FieldGroup#GeneralData'
    },
],
     
             

)