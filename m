Subject: Firewirew Dev without a copy of the 1394 Specs....grrr
From: Sean Bruno <sean.bruno@dsl-only.net>
Date: Thu, 05 Jun 2008 20:25:57 -0700
Message-Id: <1212722757.3385.3.camel@home-desk>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I've been working on the FreeBSD firewire target for a while now and
have it working with Linux, FreeBSD and OSX initiators.  Yet, Windows
eludes me to this point.  It seems to be trying to read from the
Configuration ROM at ffff:f0000400 and all seems to be well until it
reads past ffff:f0000428 .

Can someone who has the 1394 Spec tell me what is supposed to be there
that could be causing a Windows initiator to fail an SBP target?

Sean




