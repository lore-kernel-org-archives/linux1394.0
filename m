Message-ID: <500F38C5.7020104@redhat.com>
Date: Tue, 24 Jul 2012 17:07:33 -0700
From: Andy Grover <agrover@redhat.com>
MIME-Version: 1.0
Subject: Re: finding guids of local fw devices
References: <500DA367.2050303@redhat.com> <20120724020400.5f026290@stein>
	<500DEE4A.7020804@redhat.com> <500E48CF.70809@bootc.net>
	<500ED9F7.5060109@redhat.com> <500EE095.2020400@bootc.net>
	<500EECD0.6020300@redhat.com> <500F0BFC.3030103@bootc.net>
In-Reply-To: <500F0BFC.3030103@bootc.net>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Chris Boot <bootc@bootc.net>
Cc: linux1394-devel@lists.sourceforge.net, Stefan Richter <stefanr@s5r6.in-berlin.de>, target-devel <target-devel@vger.kernel.org>

On 07/24/2012 01:56 PM, Chris Boot wrote:
>> I plug in to a port on card A, I see the LUNs.
>> I plug in to a port on card B, I get nothing.
>>
>> Yes?
> 
> I wish that were the case, but no. The FireWire stack in Linux has no
> way to only expose a unit on one fw_card - you get your unit on all the
> config directories (all fw_cards) when you register it. The way I wrote
> the SBP target, when you create a tport, the GUID that is the name of
> the tport turns into the GUID in the SBP target's unit structure, and
> has no connection with any specific fw_device.

Now I understand why you were saying the tport GUID can be arbitrary.

ISTR you talking about this when you were implementing sbp target, and I
didn't get it then but didn't ask further. Thanks for the explanation.

Not sure if this is a bug or a feature, but it *is* different than other
target fabrics. :) The best way forward may be to just limit sbp fabric
to a singleton target (with some dummy name), which will have the single
tpg with the 1+ luns underneath, and accessible from all fw cards.

Regards -- Andy



