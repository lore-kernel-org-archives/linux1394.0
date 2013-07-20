Date: Sat, 20 Jul 2013 11:20:21 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [git pull] FireWire updates post v3.10
Message-ID: <20130720112021.5181804c@stein>
In-Reply-To: <20130707104925.5e1fcf5b@stein>
References: <20130707104925.5e1fcf5b@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Jul 07 Stefan Richter wrote:
> Linus,
> 
> please pull from the tag "firewire-updates" at
> 
>     git://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394.git firewire-updates
> 
> to receive the following IEEE 1394 (FireWire) subsystem changes:
> Make struct ieee1394_device_id.driver_data actually avaliable to
> 1394 protocol drivers.  This is especially useful to 1394 audio drivers
> for model-specific parameters and methods.
> 
> Stefan Richter (2):
>       firewire: introduce fw_driver.probe and .remove methods
>       firewire: remove support of fw_driver.driver.probe and .remove methods

Since this is now in the mainline, driver developers basically have two
options to migrate out-of-mainline code:

  a) Merge mainline commit 94a87157cde9, which can be done for example by
     git pull git://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394.git fw_driver-api-transition
     From this commit on, both the old and the new in-kernel API is supported.
     That is, you can update your code to the new API in a subsequent commit
     at your convenience without breaking bisectability.

  b) Rebase your code onto v3.11-rc1 or later.  In this case, your code must
     use the new in-kernel API immediately.  A driver with the old API would
     crash at runtime when .probe is entered.

-- 
Stefan Richter
-=====-===-= -=== =-=--
http://arcgraph.de/sr/



