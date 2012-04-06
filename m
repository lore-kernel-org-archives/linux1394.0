MIME-Version: 1.0
In-Reply-To: <20120402174057.6014e553@stein>
References: <20120402005747.5de68180@stein>
	<CACVXFVPydg5_BiRJV0Vwa1biXBkwd4_pqQ9yyqKU_+aq+bv12Q@mail.gmail.com>
	<20120402174057.6014e553@stein>
Date: Fri, 6 Apr 2012 11:20:15 +0800
Message-ID: <CACVXFVO+LG8OaNGVfSEg7ZRP9a0=njCtkgN-9a9yADsK+hYFjQ@mail.gmail.com>
Subject: Re: [PATCH] firewire: ohci: handle register access failure in SClk
	domain
From: Ming Lei <ming.lei@canonical.com>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>, Ayan George <ayan.george@canonical.com>
Cc: Nils Cant <nils@krash.be>, Vianney <vidac2000@yahoo.fr>, Joel Bourrigaud <joel@bourrigaud.info>, =?ISO-8859-1?Q?Bj=F8rn_Forbord?= <bforbord@broadpark.no>, Marc Legris <marc.legris@canonical.com>, Nikita Kitaev <nikitakit@gmail.com>, Robrecht Dewaele <robrecht.dewaele@gmail.com>, Steve Kroon <kroon@sun.ac.za>, linux1394-devel@lists.sourceforge.net, Klaus Pedersen <projectu@gmail.com>

Add Ayan George.

On Mon, Apr 2, 2012 at 11:40 PM, Stefan Richter
<stefanr@s5r6.in-berlin.de> wrote:
> On Apr 02 Ming Lei wrote:
>> Marc, remember that you have the Dell laptop at hand, so could you help
>> to do the test? If yes, I can build a kernel package on upstream kernel
>> with Stefan's patch and send the link to you.
>
> I possibly included a wrong email address of Marc's in my patch posting...

The address should be correct, but I can't reach Marc any longer via it, and
Ayan has the Dell machine with O2 Micro FireWire too, and he is glad to
test the patch and feedback the test result later.

> Anyway; to apply the patch without extensive conflict resolution you need
> either 3.4-rc1, or one of 3.{1,2,3} with kernel.org's linux1394.git #mast=
er
> pulled in. =A0Alternatively I used to have firewire combo patches at
> http://user.in-berlin.de/~s5r6/linux1394/updates/ but these are a little
> bit behind right now.

Looks the patch can be applied against upstream cleanly.

Thanks,
--
Ming Lei



