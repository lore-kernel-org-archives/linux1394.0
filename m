From: Erik Andersen <andersen@codepoet.org>
Subject: Re: cold plugged drives and sbp2 login timeouts
Message-ID: <20031017034209.GA18658@codepoet.org>
Reply-To: andersen@codepoet.org
References: <20031016053359.GA989@codepoet.org> <1066360493.2922.63.camel@kino.dennedy.org> <20031017032621.GA18336@codepoet.org>
Mime-Version: 1.0
In-Reply-To: <20031017032621.GA18336@codepoet.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Oct 16 20:46:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Thu Oct 16, 2003 at 09:26:21PM -0600, Erik wrote:
> On Thu Oct 16, 2003 at 11:14:54PM -0400, Dan Dennedy wrote:
> > I wonder if the reset is interfering. Is this message reproducible in
> > your failure case?
> 
> Yes.  100% reproducible for the failure case.  Bit I also
> see it (a bit later) on my laptop, which for whatever reason
> never has the problem.  On my laptop  I see this sequence:
> 
> ieee1394: Host added: ID:BUS[0-00:1023]  GUID[464fc0001f3ee001]
> ieee1394: Node added: ID:BUS[0-01:1023]  GUID[0004da00e0014991]
> ieee1394: Node added: ID:BUS[0-02:1023]  GUID[0004da00e0014aa2]
> ieee1394: Node added: ID:BUS[0-03:1023]  GUID[0004da00e0014c68]
> ieee1394: Node added: ID:BUS[0-04:1023]  GUID[0004da00e0014aa5]
> ieee1394: The root node is not cycle master capable; selecting a new root node and resetting...
> sbp2: $Rev$ Ben Collins <bcollins@debian.org>
> 
> So (at least in this little bit of log) the only significant
> thing is that sbp2 seems to be loaded after the "selecting a new
> root node" message.  I suppose if sbp2 is loader, prior to
> selecting a new root node that might be a bad thing....

I should have proofread my mail.  A bit hard to parse through
all the typos.  Let me try that again....

The "selecting a new root node" message is 100% reproducible, but
I see it on bootup both when sucessful, and when not sucessful
at finding the sbp2 devices.

My laptop (older and slower CPU) is always able to properly
login to all sbp2 devices.  Curiously though, the sbp2 msg
is printed after the "selecting a new root node" message,
while on my other systems (uber fast), the sbp2 message is
printed prior to the "selecting a new root node" message.

I suppose an easy way to check if this is a simple race
would be for me to add a long sleep to sbp2_module_init()

 -Erik

--
Erik B. Andersen             http://codepoet-consulting.com/
--This message was written using 73% post-consumer electrons--



