From: "Alexander Neundorf" <a.neundorf-work@gmx.net>
MIME-Version: 1.0
References: <200403161253.10320.alois.flamme@gmx.de>
Subject: Re: registering large address-ranges failes
Message-ID: <23916.1079507747@www62.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar 16 23:16:08 2004
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Alois Flammensboeck <alois.flamme@gmx.de>
Cc: linux1394-devel@lists.sourceforge.net

> Hi, 
> Is there any known bug in libraw1394 rev139 together with ieee1394  
> Kernel-Module with arm-patch for kernel 2.4 that registering of  
> address-ranges larger than 128 kB will fail immediatly. I have this 
> problem  
> and I don't know how to solve. I don't know exactly, but I think that some

> times ago I had the same combination running without these errors. At the 

> moment I can exclude that any wrong parameter will be sent to  
> raw1394_arm_register (I'm programming in ObjectPascal(Kylix)) because I've

> checked this. With Kernel 2.6 on another machine it is also no problem. 
> But  on my workstation here with kernel 2.4.22 it will be one. 
>  
> Thanks in advance 
> Alois 
 
Hi Alois, 
 
it should work. Which version of the ieee1394 are you using ? Which patch do
you mean ? 
You need the current ieee1394 sources from www.linux1394.org from the 2.4
branch, and maybe my patch 
from www.neundorf.net (under IEEE1394). 
 
Bye 
Alex 
 

-- 
+++ NEU bei GMX und erstmalig in Deutschland: TÜV-geprüfter Virenschutz +++
100% Virenerkennung nach Wildlist. Infos: http://www.gmx.net/virenschutz




