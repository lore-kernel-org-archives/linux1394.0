Message-ID: <494BAC87.2020501@s5r6.in-berlin.de>
Date: Fri, 19 Dec 2008 15:15:35 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Two applications steal their isoc packets from each other
References: <494A5F34.7090300@mpifr-bonn.mpg.de>
	<494AE2E3.6030602@s5r6.in-berlin.de>
	<494B9356.2070000@mpifr-bonn.mpg.de>
	<494BA9C7.6070806@s5r6.in-berlin.de>
In-Reply-To: <494BA9C7.6070806@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: en <en@mpifr-bonn.mpg.de>
Cc: linux1394-devel@lists.sf.net

> en wrote:
>> Stefan Richter schrieb:
>>> The library and drivers let you create multiple iso receive contexts for
>>> the same channel, but then these contexts will behave randomly as the
>>> OHCI spec says.
>> 
>> That means it makes no sense to have multiple contexts for the
>> same channel.

The OHCI spec does not even differentiate between active and inactive
contexts sharing a channel.  As I read it, behaviour is undefined even
if there are only inactive duplicate contexts.  Hence I suppose we
should change ohci1394 and firewire-ohci to fail the creation of a new
IR context for a channel for which another IR context already exists.
-- 
Stefan Richter
-=====-==--- ==-- =--==
http://arcgraph.de/sr/

