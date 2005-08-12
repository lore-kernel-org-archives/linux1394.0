Message-ID: <42FC6928.4020907@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Some Questions about Libraw1394 Please Help
References: <533df3cf050809064860636df9@mail.gmail.com> <42FB8FD6.4000004@s5r6.in-berlin.de> <533df3cf05081112521e9006ad@mail.gmail.com> <200508112248.57281.matthias@php-site.de> <42FC60A3.6040906@informatik.uni-bremen.de>
In-Reply-To: <42FC60A3.6040906@informatik.uni-bremen.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Aug 12 02:18:28 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Arne Caspari <arnem@informatik.uni-bremen.de>, Michal Porzuczek <mporzuczek@gmail.com>

Arne Caspari wrote:
> He has a camera that captures >1000 FPS high resolution images ( 512x512 
> or even 1024x1024 ) to internal memory. The images have to be fetched 
> asynchronously.

Does the PC fetch them by read requests (and Michal has to implement a 
tag handler that catches read responses from the camera)? Or does the 
camera write to the PC's memory, similar to how SBP-2 works (and Michal 
hast to implement an ARM tag handler that catches write requests to the 
PC)? Well, I guess Michal might get answers to such questions from the 
camera's manufacturer.
-- 
Stefan Richter
-=====-=-=-= =--- -==--
http://arcgraph.de/sr/



