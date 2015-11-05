Date: Thu, 5 Nov 2015 15:27:32 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Race condition between fw_device_init/fw_device_shutdown
Message-ID: <20151105152732.2477bdbf@kant>
In-Reply-To: <563B2314.9090901@mail.de>
References: <c664e63df60d2716b9757f6c771865e6@gatzka.org>
	<5311F319.5000009@hurleysoftware.com> <563B2314.9090901@mail.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ralf Moder <ralf.moder@mail.de>
Cc: linux1394-devel@lists.sourceforge.net

On Nov 05 Ralf Moder wrote:
> >-----Original Message-----
> >From: Peter Hurley [mailto:peter@hurleysoftware.com]
> >Sent: Saturday, March 01, 2014 3:48 PM
> >To: stephan.gatzka@gmail.com; linux1394-devel@lists.sourceforge.net;
> >Stefan Richter
[...]

> In our test environment (27 modules connected via firewire, each having
> a powerpc mpc5200 cpu running linux 3.14.17 on it) we have an error
> image, that seems related to one of the points listed above. After
> system start (power on) there are round about 80 bus resets until all
> devices finished booting. And sometimes we see the following error on
> one or more modules:
> - all required devices (fw_device, fwnet_device,...) for all connected
> modules seems to exist
> - but for some devices the nodeid and the generation is no longer
> updated in case of a bus reset
> - printk's have shown that the bus reset initiate a fw_node_event with
> FW_NODE_UPDATED and in error case node->data == NULL (core-device.c line
> 1293). That explains why these devices can not be updated but we do not
> know why node->data == NULL.Additional bus resets does not repair this
> error state.
> - We tested all the possible errors Peter mentioned above but no one
> seems to explain our error.
> 
> Has anyone an idea for a ninth case of error?
> I should mention that we have expanded our state machine as Stephan has
> suggested above in order to avoid duplicate devices.

IOW you applied "[PATCH] Revive existing device even if its still
running." from Stephan Gatzka, March 8 2014,
<1394271824-8802-1-git-send-email-stephan.gatzka@gmail.com> or something
similar?

> The realization of this state machine seems very complicated and
> contains a large number of possible errors. Would it not be better to
> revise once again or rewrite?

It definitely needs to be revised.  All the reports and patches from Peter
and Stephan from Q1 2014 are still sitting in my inbox to act upon.  Plus
I still want to investigate my own vague ideas about reorganizing what the
roles of card->lock, fw_device_rwsem, and maybe another new mutex should
be.  I am still in the process of wrestling some of my life back from the
day job, in order to once again be able to contribute more than small
trivial things.
-- 
Stefan Richter
-=====-===== =-== --=-=
http://arcgraph.de/sr/



