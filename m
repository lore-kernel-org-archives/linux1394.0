Subject: Re: [libdc1394-devel] [PATCH] allow multiple camera software
	versions
From: Damien Douxchamps <d.douxchamps@tele.ucl.ac.be>
In-Reply-To: <20040629133022.2fea61d0.rddunlap@osdl.org>
References: <1088522485.628.59.camel@spiff>
	 <20040629133022.2fea61d0.rddunlap@osdl.org>
Message-Id: <1090145816.627.47.camel@spiff>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jul 19 00:37:07 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux 1394 development list <linux1394-devel@lists.sourceforge.net>

Hi all,

Are there any objections on this patch?

Otherwise Ben or Dan, please commit :-)

Damien

On Tue, 2004-06-29 at 22:30, Randy.Dunlap wrote:
> On Tue, 29 Jun 2004 17:21:25 +0200 Damien Douxchamps wrote:
> 
> | Hi all,
> | 
> | I tried to make hotplug work with IIDC cameras but it does not work.
> | This seems to be because the hotplug file "modules.ieee1394map" contains
> | only the 0x100 version number, while IIDC cameras can have 0x100, 0x101
> | or 0x102.
> | 
> | Wouldn't it be good to add these lines to the hotplug file?
> 
> or to the driver source file?  [patch below]
> 
> Is there a general need for this to be a range and specified
> as a min and max in the id_table structure?
> [with a corresponding change to nodemgr_bus_match()]
> Oh, that may cause other changes in hotplug userspace, probably
> best not to do that now.
> 
> 
> Allow camera protocol version numbers 0x100 - 0x102.
> 
> Signed-off-by: Randy Dunlap <rddunlap@osdl.org>
> 
> 
> diffstat:=
>  drivers/ieee1394/video1394.c |   10 ++++++++++
>  1 files changed, 10 insertions(+)
> 
> diff -Naurp ./drivers/ieee1394/video1394.c~vid1394_versions ./drivers/ieee1394/video1394.c
> --- ./drivers/ieee1394/video1394.c~vid1394_versions	2004-06-15 22:18:59.000000000 -0700
> +++ ./drivers/ieee1394/video1394.c	2004-06-29 08:05:22.000000000 -0700
> @@ -1255,6 +1255,16 @@ static struct ieee1394_device_id video13
>  		.specifier_id	= CAMERA_UNIT_SPEC_ID_ENTRY & 0xffffff,
>  		.version	= CAMERA_SW_VERSION_ENTRY & 0xffffff
>  	},
> +	{
> +		.match_flags	= IEEE1394_MATCH_SPECIFIER_ID | IEEE1394_MATCH_VERSION,
> +		.specifier_id	= CAMERA_UNIT_SPEC_ID_ENTRY & 0xffffff,
> +		.version	= (CAMERA_SW_VERSION_ENTRY + 1) & 0xffffff
> +	},
> +	{
> +		.match_flags	= IEEE1394_MATCH_SPECIFIER_ID | IEEE1394_MATCH_VERSION,
> +		.specifier_id	= CAMERA_UNIT_SPEC_ID_ENTRY & 0xffffff,
> +		.version	= (CAMERA_SW_VERSION_ENTRY + 2) & 0xffffff
> +	},
>  	{ }
>  };
>  
-- 
  _    Damien Douxchamps
 ('-   PhD Student / Research Assistant
 //\   Image Processing Group, Communications Lab, UCL, Belgium
 V_/_  http://www.tele.ucl.ac.be/MEMBERS/Douxchamps_Damien_e.html




