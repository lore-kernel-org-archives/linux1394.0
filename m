Message-ID: <48810E5A.7050306@s5r6.in-berlin.de>
Date: Fri, 18 Jul 2008 23:42:50 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: problem with cable box after update from Gutsy to Hardy
References: <27dd34e60807180227p447d8231y54d1f5274a502659@mail.gmail.com>	
	<48807E46.5070609@s5r6.in-berlin.de>	
	<1216389601.31402.43.camel@sxpert.obs.ujf-grenoble.fr>	
	<1216409343.2970.16.camel@godzilla>	
	<27dd34e60807181251h7c3d7f98r55b4fd9f7a036341@mail.gmail.com>	
	<tkrat.95aa8db66624eba8@s5r6.in-berlin.de>
	<27dd34e60807181414g3f05a5ccwc95b58f5b6356c2e@mail.gmail.com>
In-Reply-To: <27dd34e60807181414g3f05a5ccwc95b58f5b6356c2e@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, Linux_1394 <linux1394-user@lists.sourceforge.net>, Norm Dressler <mlists@dressler.ca>

Dan Dennedy wrote:
> Also, I noticed recently on my 2.6.23 kernel that ieee1394 failed to
> register a device node for my Canopus DV converter, but firewire had
> no problem. The kernel messages told me that it failed to parse the
> config ROM or...

The "Error parsing configrom" is often just a transient error.  This is 
better implemented in the new drivers; if you get a "giving up on config 
rom" message from them, then it's very likely the final word.

> that could have been a red herring because I was
> going through a firewire hub on my case that has an extremely minimal
> config ROM, and it always complains about that... hmm.

I have a hub too whose PHY is wired up to send selfIDs with "link 
active" bit switched on, even though it doesn't contain a link layer 
chip.  But such offenders should be easy to spot by the node ID in 
nodemgr's log message.
-- 
Stefan Richter
-=====-==--- -=== =--=-
http://arcgraph.de/sr/



