Message-ID: <40637C01.3010805@controlnet.com>
From: Mark Knecht <mknecht@controlnet.com>
MIME-Version: 1.0
Subject: Re: finding the busmgr (was Re: best snv stack version for a	2.4.25
 kernel?)
References: <200403252252.i2PMqer5013605@einhorn.in-berlin.de> <1080259111.5998.86.camel@stevek.sncorp.intranet.com>
In-Reply-To: <1080259111.5998.86.camel@stevek.sncorp.intranet.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar 25 16:41:03 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, andersen@codepoet.org

Steve Kinneberg wrote:

> There's not a whole lot of code that uses busmgr_id.  Right now it is
> set to -1 after a bus reset, is looked at by one part of the IRM code,
> and printed when /proc/bus/ieee1394/devices is read.
> 

I presume this probably would matter in your Ethernet over 1394 code 
where you expect to be hooking up to Win XP? In that case you're pretty 
much guaranteed that there would be an existing IRM and Bus Manager when 
you attach the Linux box to an operating bus, correct?

- Mark



