Subject: Re: Address Register Mapping
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <41BA0C32.4030607@raytheon.com>
References: <41BA0C32.4030607@raytheon.com>
Message-Id: <1102826436.13515.5.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Dec 11 20:48:03 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Robert Crocombe <rwcrocombe@raytheon.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Yes, for example, we use this functionality in libiec61883 to let an
application virtually host and respond to read and lock transactions
against "plug control register" addresses defined in IEC 61883
specification.

On Fri, 2004-12-10 at 13:50 -0700, Robert Crocombe wrote:
> I am looking for a way to simulate the behavior of a device while the 
> hardware is under design.  Part of this is Firewire traffic.  From 
> looking through the raw1394.[c,h] files, I see the various arm_* 
> functions, which appear to provide this necessary functionality.  Before 
> I go haring off into some odd direction, I would just like to confirm 
> with more experienced developers that my understanding is correct: that 
> I would be able to receive asynchronous commands directed to various 
> addresses and respond with the data that the real device, were it 
> present, would generate.





