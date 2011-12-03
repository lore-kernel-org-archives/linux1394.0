MIME-Version: 1.0
In-Reply-To: <20111202162947.078c3c35@stein>
References: <CACVXFVP1QtpksnKZjrJhd6k0yVOF_BGuy1O=+7DWvRCkW700MA@mail.gmail.com>
	<20111202162947.078c3c35@stein>
Date: Sat, 3 Dec 2011 18:21:26 +0800
Message-ID: <CACVXFVN=45R8aXaEAHqEbPDO41N09Xh4He=rwh4Ty4ZJ=Up+Zw@mail.gmail.com>
Subject: Re: [BUG] Firewire nonfunctional after suspend on dell Latitude XT3
From: Ming Lei <tom.leiming@gmail.com>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Hi Stefan,

On Fri, Dec 2, 2011 at 11:29 PM, Stefan Richter
<stefanr@s5r6.in-berlin.de> wrote:
> On Dec 02 Ming Lei wrote:
>> On 3.2 -rc2, =A0firewire HDD. can't be recognized on our test machine af=
ter
>> system sleep, and the below failure messages were dumped:
>>
>> [ =A0372.989761] firewire_ohci: Register access failure - please notify =
linux1394-devel@lists.sf.net
>
> This "register access failure" interrupt is a cop-out that was added in
> version 1.1 of the OHCI-1394 specification.

But I don't know why a Firewire HDD. will be not recognized or detected
by firewire bus after the failure comes.


thanks,
--=20
Ming Lei



