From: Jarod Wilson <jwilson@redhat.com>
Subject: Re: Firewirew Dev without a copy of the 1394 Specs....grrr
Date: Thu, 5 Jun 2008 23:55:23 -0400
References: <1212722757.3385.3.camel@home-desk>
In-Reply-To: <1212722757.3385.3.camel@home-desk>
MIME-Version: 1.0
Message-Id: <200806052355.24559.jwilson@redhat.com>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Thursday 05 June 2008 11:25:57 pm Sean Bruno wrote:
> I've been working on the FreeBSD firewire target for a while now and
> have it working with Linux, FreeBSD and OSX initiators.  Yet, Windows
> eludes me to this point.  It seems to be trying to read from the
> Configuration ROM at ffff:f0000400 and all seems to be well until it
> reads past ffff:f0000428 .
>
> Can someone who has the 1394 Spec tell me what is supposed to be there
> that could be causing a Windows initiator to fail an SBP target?

No clue offhand, but:

http://wiki.linux1394.org/Links/Specs

-- 
Jarod Wilson
jwilson@redhat.com



