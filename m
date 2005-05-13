Mime-Version: 1.0 (Apple Message framework v622)
Message-Id: <beb6a5499bc966cf750981f28245422d@key.net>
From: Travis Griggs <tgriggs@key.net>
Subject: heads up with mlockall()
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri May 13 12:50:27 2005
Content-Type: text/plain;
	charset="US-ASCII";
	format="flowed"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

It is common advice when doing steady state computations with 
isochronous transmissions to run your program as root and use 
techniques such as using the SCHED_RR/SCHED_FF for your process/thread 
priority as well as locking memory in memory via something like all 
mlockall(MCL_CURRENT | MCL_FUTURE). If you're experiencing lots of 
dropped packets, it is likely that not doing this is your problem.

However there is an interesting side affect with doing this. For each 
pthread you create in your program, you'll end up with an additional 
8MB of wired memory. A program that makes use of 10 or 20 pthreads can 
get pretty large (and wired large too) pretty quick. Using 
pthread_attr_t at pthread_create() time can alleviate this. We were 
able to shrink our 194 MB program to about 20 by doing this. The 
following helper function illustrates the technique:

#define ENOUGH_MEMORY_FOR_ANYBODY (640 * 1024)

int32_t makePThread(pthread_t * thread, void * (*start_routine)(void 
*), void * arg)
{
         pthread_attr_t attributes;
         pthread_attr_init(&attributes);
         pthread_attr_setstacksize(&attributes, 
ENOUGH_MEMORY_FOR_ANYBODY);

         return (pthread_create(thread, &attributes, start_routine, 
arg));
}

Of course, you'll have to arrive at your own definition of what 
ENOUGH_MEMORY_FOR_ANYBODY should be. :)

--
Travis Griggs
Objologist
My Other Machine runs OSX. But then... so does this one.


-----------------------------------------
DISCLAIMER: This email is bound by the terms and conditions described at
http://www.key.net/disclaimer.htm




