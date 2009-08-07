Message-ID: <4A7C223A.3070205@s5r6.in-berlin.de>
Date: Fri, 07 Aug 2009 14:46:50 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Exports in the JuJu stack
References: <E3D30CC4-F39D-4193-AA3F-7DBFE6E19D51@mhlabs.com>
	<4A7BD5E2.4050709@s5r6.in-berlin.de>
In-Reply-To: <4A7BD5E2.4050709@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "B.J. Buchalter" <bj@mhlabs.com>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> B.J. Buchalter wrote:
>> It does not seem like the current (2.6.30) implementation of the  
>> firewire-core exports any access to the isochronous infrastructure to  
>> other kernel modules, nor does it provide an API for adding units to  
>> the ConfigRom.
> 
> Current is 2.6.31(-rc) :-) and it does export iso and ROM functions due 
> to the firewire-net driver which was added post 2.6.30.

PS:
 From 2.6.31-rc1 on, firewire-core's exported symbols are declared in 
inlude/linux/firewire.h, i.e. by #include <linux/firewire.h>.

High-level drivers (protocol drivers) include <linux/firewire.h> and 
<linux/firewire-constants.h>.  Low-level drivers (controller drivers, 
i.e. firewire-ohci), include also the local header file "core.h".
-- 
Stefan Richter
-=====-==--= =--- --===
http://arcgraph.de/sr/



