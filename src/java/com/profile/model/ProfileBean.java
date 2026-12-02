/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.profile.model;

import java.io.Serializable;

public class ProfileBean implements Serializable {
    private String studentID;
    private String studentname;
    private String programme;
    private String email;
    private String hobbies;
    private String introduction;

    public ProfileBean() {
    }

    public ProfileBean(String studentID, String studentname, String programme, String email, String hobbies, String introduction) {
        this.studentID = studentID;
        this.studentname = studentname;
        this.programme = programme;
        this.email = email;
        this.hobbies = hobbies;
        this.introduction = introduction;
    }

    public String getStudentID() { 
        return studentID; 
    }
    public void setStudentID(String studentID) { 
        this.studentID = studentID; 
    }

    public String getStudentname() { 
        return studentname; 
    }
    public void setStudentname(String studentname) { 
        this.studentname = studentname; 
    }

    public String getProgramme() { 
        return programme; 
    }
    public void setProgramme(String programme) { 
        this.programme = programme; 
    }

    public String getEmail() { 
        return email; 
    }
    public void setEmail(String email) { 
        this.email = email; 
    }

    public String getHobbies() { 
        return hobbies; 
    }
    public void setHobbies(String hobbies) { 
        this.hobbies = hobbies; 
    }

    public String getIntroduction() { 
        return introduction; 
    }
    public void setIntroduction(String introduction) { 
        this.introduction = introduction; 
    }
}