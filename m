Message-ID: <4A0AC294.40500@ru.ac.za>
Date: Wed, 13 May 2009 14:52:36 +0200
From: Philip Foulkes <p.foulkes@ru.ac.za>
MIME-Version: 1.0
Subject: Re: Get number of iso context
References: <4A0AB70B.7010300@alunos.isel.ipl.pt>
In-Reply-To: <4A0AB70B.7010300@alunos.isel.ipl.pt>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Alaney_D=F3ria?= <27978@alunos.isel.ipl.pt>
Cc: linux1394-devel@lists.sourceforge.net

Hi Alaney,

The guy who originally worked on the project works in the same 
department as me. His name is at the bottom of the web page that you 
gave. A contact e-mail address is there as well:

Shaun Bangay
cssb@users.sourceforge.net

I'm not too sure if that address is still in use -- if not, try

s.bangay@ru.ac.za

Regards,

Philip

Alaney Dória wrote:
> Hi I'm trying to port the alsa-amtp (mlan - 
> http://mlanalsa.sourceforge.net/ )  driver to kernel 2.6.
> The driver model will be the same, to add firewire support  on alsa.
>
> I need to know the best/easiest way to get number of available channels 
> and bandwidth.
>
> Anyone has the contact of the guy is working on this project ?  Google 
> Summer Code: IEC 68831-6 support for the new FireWire stack for The 
> Linux Foundation
> http://socghop.appspot.com/student_project/show/google/gsoc2009/linux_foundation/t124022664340, 
> I was thinking that maybe we could talk and try to help each other.
>
> Another thing I would suggest is to add the following code to librom to 
> detect mlan devices, just in case anyone need to use the library.
> --------------------rom1394.h---------------------------
> ....
> +
> typedef enum rom1394_node_types_enum {
>     ROM1394_NODE_TYPE_UNKNOWN,
>     ROM1394_NODE_TYPE_DC,
>     ROM1394_NODE_TYPE_AVC,
>     ROM1394_NODE_TYPE_SBP2,
>     ROM1394_NODE_TYPE_CPU,
>     ROM1394_NODE_TYPE_AMTP  //MLAN PROTOCOL
> } rom1394_node_types;
> +
> ....
>
> -----------------rom1394_main.c-------------------------
> //Description: this change is to allow the Mlan Enabler to
> identify the device as mlan, and to use the proper driver.
> ...
> +
> rom1394_node_types rom1394_get_node_type(rom1394_directory *dir)
> {
>   
>     if (dir->unit_spec_id == 0xA02D)
>     {
>         if (dir->unit_sw_version == 0x100)
>         {
>             return ROM1394_NODE_TYPE_DC;
>               }
>               else if(dir->unit_sw_version == 0x300) //ID protocol for 
> AMTP or 61883-6 (MLAN)
>               {
>                  return ROM1394_NODE_TYPE_AMTP;
>               }
>         else if (dir->unit_sw_version & 0x010000)
>         {
>             return ROM1394_NODE_TYPE_AVC;
>         }
>     }
>     else if (dir->unit_spec_id == 0x609E && dir->unit_sw_version == 0x10483)
>     {
>         return ROM1394_NODE_TYPE_SBP2;
>     }
>     return ROM1394_NODE_TYPE_UNKNOWN;
> }
> +
> ....
>
> Alaney Kilson Dória
>
>
>
> ------------------------------------------------------------------------------
> The NEW KODAK i700 Series Scanners deliver under ANY circumstances! Your
> production scanning environment may not be a perfect world - but thanks to
> Kodak, there's a perfect scanner to get the job done! With the NEW KODAK i700
> Series Scanner you'll get full speed at 300 dpi even with all image 
> processing features enabled. http://p.sf.net/sfu/kodak-com
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
>
>   




