Message-ID: <4A0AB70B.7010300@alunos.isel.ipl.pt>
Date: Wed, 13 May 2009 13:03:23 +0100
From: =?ISO-8859-1?Q?Alaney_D=F3ria?= <27978@alunos.isel.ipl.pt>
MIME-Version: 1.0
Subject: Get number of iso context
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi I'm trying to port the alsa-amtp (mlan - 
http://mlanalsa.sourceforge.net/ )  driver to kernel 2.6.
The driver model will be the same, to add firewire support  on alsa.

I need to know the best/easiest way to get number of available channels 
and bandwidth.

Anyone has the contact of the guy is working on this project ?  Google 
Summer Code: IEC 68831-6 support for the new FireWire stack for The 
Linux Foundation
http://socghop.appspot.com/student_project/show/google/gsoc2009/linux_foundation/t124022664340, 
I was thinking that maybe we could talk and try to help each other.

Another thing I would suggest is to add the following code to librom to 
detect mlan devices, just in case anyone need to use the library.
--------------------rom1394.h---------------------------
....
+
typedef enum rom1394_node_types_enum {
    ROM1394_NODE_TYPE_UNKNOWN,
    ROM1394_NODE_TYPE_DC,
    ROM1394_NODE_TYPE_AVC,
    ROM1394_NODE_TYPE_SBP2,
    ROM1394_NODE_TYPE_CPU,
    ROM1394_NODE_TYPE_AMTP  //MLAN PROTOCOL
} rom1394_node_types;
+
....

-----------------rom1394_main.c-------------------------
//Description: this change is to allow the Mlan Enabler to
identify the device as mlan, and to use the proper driver.
...
+
rom1394_node_types rom1394_get_node_type(rom1394_directory *dir)
{
  
    if (dir->unit_spec_id == 0xA02D)
    {
        if (dir->unit_sw_version == 0x100)
        {
            return ROM1394_NODE_TYPE_DC;
              }
              else if(dir->unit_sw_version == 0x300) //ID protocol for 
AMTP or 61883-6 (MLAN)
              {
                 return ROM1394_NODE_TYPE_AMTP;
              }
        else if (dir->unit_sw_version & 0x010000)
        {
            return ROM1394_NODE_TYPE_AVC;
        }
    }
    else if (dir->unit_spec_id == 0x609E && dir->unit_sw_version == 0x10483)
    {
        return ROM1394_NODE_TYPE_SBP2;
    }
    return ROM1394_NODE_TYPE_UNKNOWN;
}
+
....

Alaney Kilson Dória





