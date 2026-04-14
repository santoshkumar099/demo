namespace std.demo;

using {cuid , managed} from '@sap/cds/common';

entity Students_Registry : cuid , managed{

    // key ID : String(30);
    NAME : String(50);
    EMAIL_ID : String(255);
    address : String(30);
    }

entity Department : cuid {
    dep_Name : String(255);
}