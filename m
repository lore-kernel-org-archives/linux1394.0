Subject: Re: raw1394 bandwidth allocation
From: Steve Kinneberg <kberg@[66.93.44.164]>
In-Reply-To: <20040128095808.GA8625@localhost>
References: <20040128095808.GA8625@localhost>
Message-Id: <1075305091.3832.12.camel@dell.kberg.us>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan 28 08:09:57 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Arne Caspari <arnem@informatik.uni-bremen.de>
Cc: linux1394 devel <linux1394-devel@lists.sourceforge.net>

On Wed, 2004-01-28 at 01:58, Arne Caspari wrote:
> Hello, 
> 
> I am curious whether there are plans to add bandwidth allocation code to the raw1394 module. 
> 
> I have already included bandwidth allocation code to my userspace code but there are reasons 
> why it should go into the module: 
> 
> If the application crashes, there is no reliable way to free the resources the app has previously 
> allocated. If you then restart the application, it will deny to open the device again because of 
> low bandwidth. 
> 
> The raw1394 application could free the bandwidth if the fd gets closed. This would at least allow 
> the application to be started again. 
> 
> The drawback of this approach would be that a device is streaming data without having the bandwidth 
> allocated ( but this is the current situation with most linux devices anyway ). 
> 
> Any comments are welcome - I would be going to implement code for bandwidth allocation into raw1394 if 
> there are no reasons against. 
> 
> 
>  -Arne

Arne,
That's an interesting idea, however, the drawback you bring up I think
would be a reason to not do this.  Is it possible to do a couple querys
to determine if the bandwidth is already allocated and the remote node
is streaming data?  If it is, then I'd suggest that the user space
application do this rather than raw1394 just blindly free up bandwidth
allocation.

Just my 2 cents,
Steve






