Subject: Re: Root node
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <1060270641.2451.215.camel@dell>
References: <20030807094552.GA17715@localhost>
	 <1060263068.8361.11.camel@dan>  <1060270641.2451.215.camel@dell>
Message-Id: <1060272439.8361.125.camel@dan>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Aug  7 09:09:04 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kberg@pobox.com>
Cc: Arne Caspari <arnem@informatik.uni-bremen.de>, Linux1394 Devel <linux1394-devel@lists.sourceforge.net>

On Thu, 2003-08-07 at 11:37, Steve Kinneberg wrote:
> > 
> > For my libdc1394 applications, I have added a root check inspired by
> > OpenH.323/pwlib's libdc1394 support. However, I took it one step
> > further, by looping X retry times and issuing a bus reset. It has been
> 
> With the PHY config packet stuff and the code that checks the root
> node's capabilities, this really shouldn't be necessary.  Could you add
> some way of reporting how many times you need to issue a bus reset to
> verify that this is still needed?

This was only needed for older revs. Revs 967 and later have been
working fine for me.





