From: Andreas Klauer <Andreas.Klauer@metamorpher.de>
Subject: Re: sbp2 kernel 2.6.9 trouble
References: <1098984695.3914.11.camel@localhost> <200410291448.49676.Andreas.Klauer@metamorpher.de> <cltra3$o7u$1@sea.gmane.org>
In-Reply-To: <cltra3$o7u$1@sea.gmane.org>
MIME-Version: 1.0
Message-Id: <200410292032.59285.Andreas.Klauer@metamorpher.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Oct 29 11:33:12 2004
Content-Type: text/plain;
  charset="windows-1252"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net, Aadu Karu <fuppel@hot.ee>

Am Friday 29 October 2004 18:32 schrieb Aadu Karu:
> Unfortunately this trick does not work, because of symbols errors when
> loading  module ieee1394 .
> Tried with 2.6.9 and 2.6.8.1 kernels.

to make it work you have to change ieee1394_types.h:

Replace the following line
           CLEAR_BITMAP((_tp)->pool, 64);          \
with this one
    memset((_tp)->pool, 0, BITS_TO_LONGS(64)*sizeof(unsigned long)); \

Otherwise the 2.6.2 sbp2 won't compile in newer 2.6.x kernels. I don't know 
about using SBP2 as a module. I compiled it directly into the kernel. And 
I don't know if the non-SBP2 ieee1394 stuff will compile. So don't select 
unnecessary things.

There seem to be so many people with this problem, isn't there anyone with 
even a little kernel programming experience who can fix this for real? 

HTH
Andreas



