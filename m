MIME-Version: 1.0
Date: Tue, 02 Jul 2013 20:45:35 +0200
From: Stephan Gatzka <stephan.gatzka@gmail.com>
Subject: Re: [PATCH] Put =?UTF-8?Q?bus=5Freset=5Fwork=20into=20it=27s=20ow?=
	=?UTF-8?Q?n=20workqueue=2E?=
In-Reply-To: <a4fd9cd7b2050f3b46c5359d60bcbe99@gatzka.org>
References: <1369455723-1584-1-git-send-email-stephan.gatzka@gmail.com>
	<20130525124405.3fe5247e@stein>
	<a4fd9cd7b2050f3b46c5359d60bcbe99@gatzka.org>
Message-ID: <eae029975306e17265efe1cc539545e1@gatzka.org>
Reply-To: stephan.gatzka@gmail.com
Content-Type: text/plain; charset=UTF-8;
 format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net, stefanr@s5r6.in-berlin.de

Hi all,

Since about one month the bus_reset_work runs perfectly in its own 
queue.

Now I wanted to merge the fix form our 3.4.x kernel into linux1394. But 
I saw that module intialization done using

module_pci_driver(fw_ohci_pci_driver);

But there seems to be no hook to intialize something per driver (what I 
want to do to allocate a per driver workqueue). So shall I revert

fe2af11c220c7bb3a67f7aec0594811e5c59e019

and go back to

static int __init fw_ohci_init(void)
and
static void __exit fw_ohci_cleanup(void)

Regards,

Stephan



