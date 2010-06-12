Date: Sat, 12 Jun 2010 20:25:18 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 0/6] firewire: some house-keeping (was Re: [PATCH 00/16]
	various FireWire patches)
In-Reply-To: <1276157325-12606-1-git-send-email-clemens@ladisch.de>
Message-ID: <tkrat.e73b38a737b22fbc@s5r6.in-berlin.de>
References: <1276157325-12606-1-git-send-email-clemens@ladisch.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On 10 Jun, Clemens Ladisch wrote:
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

Pulled, and pushed out to linux1394-2.6.git master.

On top of these, the following proposed patches, sent in follow-ups,
apply:

firewire: 'add CSR_... support' addendum
firewire: drop sizeof expressions from some request size arguments
firewire: replace get_features card driver hook
firewire: normalize STATE_CLEAR/SET CSR access interface
firewire: core: combine some repeated code
firewire: rename CSR access driver methods

 drivers/firewire/core-card.c        |    5 -
 drivers/firewire/core-cdev.c        |    2 
 drivers/firewire/core-topology.c    |    8 --
 drivers/firewire/core-transaction.c |  129 +++++-------------------------------
 drivers/firewire/core.h             |   11 ---
 drivers/firewire/ohci.c             |   42 +++++------
 drivers/firewire/sbp2.c             |   10 +-
 include/linux/firewire.h            |    6 +
 8 files changed, 58 insertions(+), 155 deletions(-)
-- 
Stefan Richter
-=====-==-=- -==- -==--
http://arcgraph.de/sr/




