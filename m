Message-ID: <4325D4DD.501@monom.org>
From: Daniel Wagner <wagi@monom.org>
MIME-Version: 1.0
Subject: Re: [Freebob-devel] Re: hotplug events missing
References: <200509112318.47650.wagi@monom.org> <4324B040.1040102@s5r6.in-berlin.de>
In-Reply-To: <4324B040.1040102@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Sep 12 12:21:01 2005
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, freebob-devel@lists.sourceforge.net

Stefan Richter wrote:
>>2) The nodemgr code seems not to handle node removes at all WRT sysfs. Is this 
>>observation correct? I suspect the lack of the code is that there is a more 
>>or less complicated problem somewhere. If there isn't a real problem just a 
>>missing feature I would also like to send a patch for this.
> 
> 
> Do you mean physical removal of devices? Nodemgr puts those node entries 
> into "limbo" instead of removing them entirely. A sysfs attribute called 
> 'in_limbo' should appear in the sysfs directory of a node that was 
> removed. Should the node appear again later, its 'in_limbo' attribute is 
> deleted again.
> 
> The user can get rid of in_limbo sysfs entries by the command
> # echo ${GUID} > /sys/bus/ieee1394/destroy_node

Hmm, but when a device is marked as limbo then there is no KOBJ_REMOVE
event fired, right? Maybe I don't understand what sysfs also offers but
as long there is no way to get informed from sysfs about that new
attribute I see a problem.

I have to look at the sysfs API.

cheers,
daniel






