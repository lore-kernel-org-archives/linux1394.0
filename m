Date: Mon, 6 Oct 2008 08:21:15 +0200
Subject: Re: subject: bug-report: get no handle with libraw1394
Message-ID: <20081006062115.GC26313@till>
References: <20080930102145.GA16635@till> <48E241A4.5090205@s5r6.in-berlin.de>
	<20080930154842.GA17701@till> <48E27411.4070304@s5r6.in-berlin.de>
MIME-Version: 1.0
In-Reply-To: <48E27411.4070304@s5r6.in-berlin.de>
From: Olaf Till <olaf.till@uni-jena.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Tue, Sep 30, 2008 at 08:46:41PM +0200, Stefan Richter wrote:
> Olaf Till wrote:
> > On Tue, Sep 30, 2008 at 05:11:32PM +0200, Stefan Richter wrote:
> >> Olaf Till wrote:
> >>> -- Linux-kernel version: 2.6.18-6-amd64 (Debian stable)
> >> Do you run 32bit libraw1394 (and 32bit client programs) on the 64bit
> >> kernel?
> > 
> > Probably yes.
> 
> If in doubt, the "file" command can tell if an executable or library is 
> 64 or 32 bit.

In addition to the other reply I should say that using a 32bit kernel
as well as --- following your suggestion --- a more recent 64bit
kernel (2.6.24-etchnhalf.1-amd64) makes this problem disappear. Olaf



