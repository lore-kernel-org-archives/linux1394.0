From: "Aadu Karu" <fuppel@hot.ee>
Subject: Re: sbp2 kernel 2.6.9 trouble
Message-ID: <cltra3$o7u$1@sea.gmane.org>
References: <1098984695.3914.11.camel@localhost> <200410291448.49676.Andreas.Klauer@metamorpher.de>
Reply-To: "Aadu Karu" <fuppel@hot.ee>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Oct 29 09:33:07 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi!
Unfortunately this trick does not work, because of symbols errors when 
loading  module ieee1394 .
Tried with 2.6.9 and 2.6.8.1 kernels.

Regards,
Aadu

"Andreas Klauer" <Andreas.Klauer@metamorpher.de> wrote in message 
news:200410291448.49676.Andreas.Klauer@metamorpher.de...
> Am Thursday 28 October 2004 19:31 schrieb Nils Faerber:
>> Using vanilla 2.6.9 with or without latest ieee1394 trunk gives me
>> various problems. First shocking experience was that the dual bay case
>> does not work anymore in any way.
>
> The usual workaround for that problem was to use kernel 2.6.2 or, if that
> isn't possible, replace the ieee1394 trunk of the newer 2.6 kernel with
> the one from 2.6.2.






