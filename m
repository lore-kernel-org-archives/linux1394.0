Subject: Re: Bandwidth and channel allocation
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <1058908615.14849.26.camel@localhost>
References: <1058908615.14849.26.camel@localhost>
Message-Id: <1058967196.3693.43.camel@dan>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul 23 06:36:01 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Arne Caspari <arnem@informatik.uni-bremen.de>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Tue, 2003-07-22 at 17:16, Arne Caspari wrote:
> Hello all, 
> 
> I want to start isoch transmission on a node. Therefore I need to find a
> free channel. How is this done with libraw1394?

You might need some way to tell the receiving device which channel to
listen on as well! This is accomplished through plug control registers
following IEC 61883-1.

> Also I would have to allocate bandwidth on the bus for this
> transmission. How could this be done?
> 
> I guess I have to send phy packets?!? 

No, you perform compare swap locks async transactions on specific
address registers of the isochronous resource manager.

> But I do not find any
> documentation on this. Could anybody point me to the right direction?

Look at the code in dv1394d video server at
http://sf.net/projects/dv1394d/ More specifically, src/raw1394util.c.

dv1394d uses channel allocation, but bandwidth calculation has been
disabled even though my functions are there. It seems as though not all
devices share the exact same set of rules regarding bandwidth. I recall
some devices allocating bandwidth they really were not using, and
perhaps some not releasing it reliably. For example, some DV devices not
currently transmitting would allocate bandwidth. In our application, we
had to specifically support simultaneous transmission to 2 DV converters
over a single bus. With bandwidth allocation enabled, sometimes our DV
server would fail to allocate the necessary bandwidth even though we
sent an AV/C Record command to the converters to explicitly put them
into receive mode. Perhaps this is a pitfall of peer-to-peer management,
where not all the rules are clear and not all devices have the same
behaviour.

BTW, I was never able to figure out exactly how to calculate bandwidth
units. A web search revealed DV to use 1800 units IIRC, but I think I
reduced it to 1600 to attempt to more reliably allow 3 DV devices
allocate bandwidth.






