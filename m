Message-ID: <4C347D4A.9000309@s5r6.in-berlin.de>
Date: Wed, 07 Jul 2010 15:12:42 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: A minor bug
References: <20100511154924.GA11700@redhat.com> <4BEA56D2.8030902@ladisch.de>
	<4BEA5B50.6090701@s5r6.in-berlin.de>
	<4C347B28.4040204@s5r6.in-berlin.de>
In-Reply-To: <4C347B28.4040204@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
>>> Jay Fenlason wrote:
>>>> When an application adds or removes a config rom descriptor block with
>>>> FW_CDEV_IOC_{ADD,REMOVE}_DESCRIPTOR, no bus reset event is generated,
>>>> either for that application, or for other applications that have
>>>> opened the local node device file.
...
> fw_core_add_descriptor() or fw_core_remove_descriptor() use
> update_config_roms() which calls driver->set_config_rom() which calls
> fw_core_initiate_bus_reset().
> 
> I.e. the feature of a bus reset happening after config ROM modification
> does actually exist, but if Jay is right then there is a bug somewhere.
>  Note that this works fine with the config ROM modification by
> firewire-net's init and exit.

Strange indeed.  firewire-net's init and exit cause bus reset/ self ID
complete events as intended (can be witnessed in dmesg), but a
firecontrol process running in parallel does not report any bus reset event.

The only thing that can be seen in firecontrol is that bus generation
numbers increase as expected.
-- 
Stefan Richter
-=====-==-=- -=== --===
http://arcgraph.de/sr/



