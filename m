Message-ID: <4C20A57C.9040107@s5r6.in-berlin.de>
Date: Tue, 22 Jun 2010 13:58:52 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: libraw1394 and kernel header files
References: <tkrat.ba0692c55cd50593@s5r6.in-berlin.de>	<tkrat.36a6d832c9b47414@s5r6.in-berlin.de>	<tkrat.9258e574ea55778b@s5r6.in-berlin.de>	<tkrat.9d6397634f2ffc70@s5r6.in-berlin.de>
	<20100621002803.8597.qmail@stuge.se>
In-Reply-To: <20100621002803.8597.qmail@stuge.se>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Peter Stuge wrote:
> Stefan Richter wrote:
>> Should we do it like libdc1394 (and like libraw1394's raw1394 backend)
>> and bundle the kernel headers in the libraw1394 source repository and
>> tarballs?
> 
> That seems odd considering other cases, e.g. libc, where the headers
> do need to be updated to get the new functionality.
> 
> I think it's fine to require real kernel headers.

OK.  I expanded the libraw1394 build instructions at
https://ieee1394.wiki.kernel.org/index.php/Juju_Migration#libraw1394 a
little bit for those who want to build libraw1394 with headers other
than the system-wide kernel headers.  (Note to self:  Remember to update
this when 2.6.36-rc1 is out.)
-- 
Stefan Richter
-=====-==-=- -==- =-==-
http://arcgraph.de/sr/



