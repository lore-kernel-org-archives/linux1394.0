Message-ID: <4C116512.6030606@s5r6.in-berlin.de>
Date: Fri, 11 Jun 2010 00:20:02 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 00/16] various FireWire patches
References: <1276157325-12606-1-git-send-email-clemens@ladisch.de>
In-Reply-To: <1276157325-12606-1-git-send-email-clemens@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

Clemens Ladisch wrote:
> The following patches since f9c70f9129f2d88645c3a26711302a7f6ba9afd0
> ("firewire: core: trivial fix for warning strings") are also available
> in the git repository at:
> 
>   git://git.alsa-project.org/alsa-kprivate.git firewire-patches
> 
> Clemens Ladisch (16):
>       firewire: ohci: speed up PHY register accesses
>       firewire: core: retry on local errors in bus manager election
>       firewire: core: add CSR STATE_CLEAR/STATE_SET support
>       firewire: add read_csr_reg driver callback
>       firewire: add CSR NODE_IDS support
>       firewire: core: add CSR RESET_START support
>       firewire: core: add CSR SPLIT_TIMEOUT support
>       firewire: add CSR CYCLE_TIME write support
>       firewire: add CSR BUS_TIME support
>       firewire: add CSR BUSY_TIMEOUT support
>       firewire: add CSR PRIORITY_BUDGET support
>       firewire: core: add CSR MAINT_UTILITY support
>       firewire: add CSR cmstr support
>       firewire: core: add CSR abdicate support
>       firewire: allocate broadcast channel in hardware
>       firewire: core: always enable cycle master packets
> 
> 
>  drivers/firewire/core-card.c        |   61 +++++-
>  drivers/firewire/core-cdev.c        |    2
>  drivers/firewire/core-topology.c    |    5
>  drivers/firewire/core-transaction.c |  220 +++++++++++++++++++++---
>  drivers/firewire/core.h             |   11 +
>  drivers/firewire/ohci.c             |  329 +++++++++++++++++++++++++++---------
>  drivers/firewire/ohci.h             |    2
>  include/linux/firewire.h            |   15 +
>  8 files changed, 518 insertions(+), 127 deletions(-)

OK.  There are some good bits in it, notably adjustable SPLIT_TIMEOUT
for certain audio devices.  Also, the bus manager implementation becomes
more cooperative and forwards-compatible with all this.  (I am not aware
of actual problems with the present bus manager, but still.)

There is also a good deal in it that lets stray Juju from its original
shape of a lean implementation.  This disturbs me; but I am just one
guy.  (And while there is a noticeably positive line count, it mostly
consists of easy to read switch() cascades in
core-transaction.c::handle_registers and
ohci.c::ohci_read/write_csr_reg.)  So, to satisfy my need to be in
control I will be sending one or another cleanup later according to my
comments (or what I believe to be cleanups), but take the series.  That
is, if no issues show up during testing and if no objections are posted
by other reviewers.

The only serious issue seems to be the writing of the controller's
NodeIDs register in 05/16 "firewire: add CSR NODE_IDS support".  If my
understanding of it is correct, let's fix it in a subsequent patch
rather than redo the series though.
-- 
Stefan Richter
-=====-==-=- -==- -=-=-
http://arcgraph.de/sr/



