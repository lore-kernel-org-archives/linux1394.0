MIME-Version: 1.0
Date: Sat, 06 Jul 2013 17:12:05 +0200
From: Stephan Gatzka <stephan.gatzka@gmail.com>
Subject: Re: [PATCH] Put =?UTF-8?Q?bus=5Freset=5Fwork=20into=20it=27s=20ow?=
	=?UTF-8?Q?n=20workqueue=2E?=
In-Reply-To: <20130706165159.76213652@stein>
References: <1369455723-1584-1-git-send-email-stephan.gatzka@gmail.com>
	<20130525124405.3fe5247e@stein>
	<a4fd9cd7b2050f3b46c5359d60bcbe99@gatzka.org>
	<eae029975306e17265efe1cc539545e1@gatzka.org>
	<20130706165159.76213652@stein>
Message-ID: <9c6b6981658d70780871381e97d3ddb0@gatzka.org>
Reply-To: stephan.gatzka@gmail.com
Content-Type: text/plain; charset=UTF-8;
 format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

> Yes, as discussed in May, the ohci.c part of fe2af11c220c needs to be
> reverted in order to add the per-driver workqueue.

O.k., I'll do that in a separate patch, but this will take some time 
because I'm now on vacation.

Stephan



