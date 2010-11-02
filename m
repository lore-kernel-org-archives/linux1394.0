Message-ID: <4CD02769.7060403@s5r6.in-berlin.de>
Date: Tue, 02 Nov 2010 15:59:53 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: libraw1394 2.0.6 released
References: <tkrat.c929664161961265@s5r6.in-berlin.de>
	<20101102093210.GR14418@ltw.loris.tv>
In-Reply-To: <20101102093210.GR14418@ltw.loris.tv>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Adrian Knoth <adi@drcomp.erfurt.thur.de>
Cc: linux1394-devel@lists.sourceforge.net, linux1394-user@lists.sourceforge.net

Adrian Knoth wrote:
> On Tue, Nov 02, 2010 at 12:23:26AM +0100, Stefan Richter wrote:
> 
> Hi!
> 
>> I also uploaded a tarball, but not yet at the usual place but to:
>> https://www.kernel.org/pub/linux/kernel/people/stefanr/libraw1394-2.0.6.tar.gz
>> Would somebody please have a look at this tarball and check whether it
>> is alright?
> 
> Compiles and installs fine here.

Good, thank you.

> I haven't compared the source against the git repo. Do you want me to do this?

The sources should be exactly those of v2.0.6 in git.  I mostly wasn't sure
about Makefile.in and such.

$ git --git-dir=libraw1394/.git describe
v2.0.6
$ wget
https://www.kernel.org/pub/linux/kernel/people/stefanr/libraw1394-2.0.6.tar.gz
--2010-11-02 15:50:03--
https://www.kernel.org/pub/linux/kernel/people/stefanr/libraw1394-2.0.6.tar.gz
Resolving www.kernel.org... 130.239.17.4, 199.6.1.164
Connecting to www.kernel.org|130.239.17.4|:443... connected.
HTTP request sent, awaiting response... 200 OK
Length: 388318 (379K) [application/x-gzip]
Saving to: `libraw1394-2.0.6.tar.gz'

100%[======================================================>] 388,318
240K/s   in 1.6s

2010-11-02 15:50:05 (240 KB/s) - `libraw1394-2.0.6.tar.gz' saved [388318/388318]

$ tar xf libraw1394-2.0.6.tar.gz
$ diff -qr libraw1394-2.0.6/src libraw1394/src
$

The tarball should now appear at the proper site shortly:
ftp://ftp.kernel.org/pub/linux/libs/ieee1394/libraw1394-2.0.6.tar.bz2
ftp://ftp.kernel.org/pub/linux/libs/ieee1394/libraw1394-2.0.6.tar.bz2.sign
ftp://ftp.kernel.org/pub/linux/libs/ieee1394/libraw1394-2.0.6.tar.gz
ftp://ftp.kernel.org/pub/linux/libs/ieee1394/libraw1394-2.0.6.tar.gz.sign
ftp://ftp.kernel.org/pub/linux/libs/ieee1394/libraw1394-2.0.6.tar.sign

Or https://www.kernel.org/pub/linux/libs/ieee1394/ ... respectively.
-- 
Stefan Richter
-=====-==-=- =-== ---=-
http://arcgraph.de/sr/



