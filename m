Date: Thu, 12 Apr 2012 07:47:12 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: ohci: handle register access failure in SClk
	domain
Message-ID: <20120412074712.6fec6796@stein>
In-Reply-To: <4F865603.1000809@canonical.com>
References: <20120402005747.5de68180@stein>
	<CACVXFVPydg5_BiRJV0Vwa1biXBkwd4_pqQ9yyqKU_+aq+bv12Q@mail.gmail.com>
	<20120402174057.6014e553@stein>
	<CACVXFVO+LG8OaNGVfSEg7ZRP9a0=njCtkgN-9a9yADsK+hYFjQ@mail.gmail.com>
	<4F865603.1000809@canonical.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ayan George <ayan.george@canonical.com>
Cc: Nils Cant <nils@krash.be>, Vianney <vidac2000@yahoo.fr>, Joel Bourrigaud <joel@bourrigaud.info>, Ming Lei <ming.lei@canonical.com>, Marc Legris <marc.legris@canonical.com>, Nikita Kitaev <nikitakit@gmail.com>, Klaus Pedersen <projectu@gmail.com>, Steve Kroon <kroon@sun.ac.za>, linux1394-devel@lists.sourceforge.net, Robrecht Dewaele <robrecht.dewaele@gmail.com>, =?UTF-8?B?QmrDuHJuIEZvcmJvcmQ=?= <bforbord@broadpark.no>

On Apr 12 Ayan George wrote:
> I tried the patch on the Dell machine with the O2 Micro controller.
> Before the patch, the controller would work (recognize a newly connected
> firewire drive) 100% of the time if the module is loaded while the drive
> was connected -- without any quirks.
> 
> Still, with the original code, if the module is loaded without the drive
> plugged in, the module would only detect the device a small fraction of
> the time and I could not find a pattern.
> 
> After the patch, I could not get the O2 Micro controller to work at all.
>  No combination of quirks helped.

Could you send a part of the kernel log which shows a session with the
patch?  Hopefully there are driver messages about when and where it goes
wrong.
-- 
Stefan Richter
-=====-===-- -=-- -==--
http://arcgraph.de/sr/



