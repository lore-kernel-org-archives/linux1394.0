Message-ID: <4F865603.1000809@canonical.com>
Date: Thu, 12 Apr 2012 00:11:47 -0400
From: Ayan George <ayan.george@canonical.com>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: ohci: handle register access failure in SClk
	domain
References: <20120402005747.5de68180@stein>
	<CACVXFVPydg5_BiRJV0Vwa1biXBkwd4_pqQ9yyqKU_+aq+bv12Q@mail.gmail.com>
	<20120402174057.6014e553@stein>
	<CACVXFVO+LG8OaNGVfSEg7ZRP9a0=njCtkgN-9a9yADsK+hYFjQ@mail.gmail.com>
In-Reply-To: <CACVXFVO+LG8OaNGVfSEg7ZRP9a0=njCtkgN-9a9yADsK+hYFjQ@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ming Lei <ming.lei@canonical.com>
Cc: Nils Cant <nils@krash.be>, Vianney <vidac2000@yahoo.fr>, Steve Kroon <kroon@sun.ac.za>, Joel Bourrigaud <joel@bourrigaud.info>, =?ISO-8859-1?Q?Bj=F8rn_Forbord?= <bforbord@broadpark.no>, Marc Legris <marc.legris@canonical.com>, Nikita Kitaev <nikitakit@gmail.com>, Robrecht Dewaele <robrecht.dewaele@gmail.com>, Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net, Klaus Pedersen <projectu@gmail.com>

On 04/05/2012 11:20 PM, Ming Lei wrote:
>> Anyway; to apply the patch without extensive conflict resolution you need
>> either 3.4-rc1, or one of 3.{1,2,3} with kernel.org's linux1394.git #master
>> pulled in.  Alternatively I used to have firewire combo patches at
>> http://user.in-berlin.de/~s5r6/linux1394/updates/ but these are a little
>> bit behind right now.
> 

I tried the patch on the Dell machine with the O2 Micro controller.
Before the patch, the controller would work (recognize a newly connected
firewire drive) 100% of the time if the module is loaded while the drive
was connected -- without any quirks.

Still, with the original code, if the module is loaded without the drive
plugged in, the module would only detect the device a small fraction of
the time and I could not find a pattern.

After the patch, I could not get the O2 Micro controller to work at all.
 No combination of quirks helped.

-ayan




