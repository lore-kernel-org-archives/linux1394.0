From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: MPEG over 1394
Message-ID: <20030630164157.A27802@morpheus>
References: <3EFBB8D4.4060904@access-4-free.com>
Mime-Version: 1.0
Content-Type: multipart/mixed; boundary="WIyZ46R2i8wDzkSu"
Content-Disposition: inline
In-Reply-To: <3EFBB8D4.4060904@access-4-free.com>; from MisfitsPlan9@access-4-free.com on Thu, Jun 26, 2003 at 09:24:04PM -0600
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jun 30 13:46:08 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jens Thomsen <MisfitsPlan9@access-4-free.com>
Cc: linux1394-devel@lists.sourceforge.net

--WIyZ46R2i8wDzkSu
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

* Jens Thomsen (MisfitsPlan9@access-4-free.com) wrote:
> I noticed in the archives that there was some mention of code that would
> do MPEG over 1394 using rawiso.  I have a Mitsubishi HS-HD2000U
> and I have been trying to record some transport streams from my linux
> box to it, to no avail.  Can someone please point me in the direction of
> this "example/test" code?

Attached is my MPEG output code. I have not worked on it recently, so
it may have some errors. But it did work for me...

(this requires rawiso, which is only in the latest 2.4/2.5 releases of
ieee1394 and libraw1394)

Regards,
Dan


--WIyZ46R2i8wDzkSu
Content-Type: text/plain; charset=us-ascii
Content-Disposition: attachment; filename="mpegout2.cpp"

/*
  mpegout.cpp

  Transmission of MPEG-2 TS streams via raw1394

  (c) 2002 Maas Digital LLC. 

  This program is free software; you can redistribute it and/or modify
  it under the terms of the GNU General Public License as published by
  the Free Software Foundation; either version 2 of the License, or
  (at your option) any later version.

  This program is distributed in the hope that it will be useful,
  but WITHOUT ANY WARRANTY; without even the implied warranty of
  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
  GNU General Public License for more details.
  
  You should have received a copy of the GNU General Public License
  along with this program; if not, write to the Free Software Foundation,
  Inc., 59 Temple Place - Suite 330, Boston, MA 02111-1307, USA.
*/

#include <libraw1394/raw1394.h>

#include <stdio.h>
#include <unistd.h>
#include <string.h>
#include <errno.h>
#include <sys/mman.h>
#include <sys/fcntl.h>
#include <sys/poll.h>
#include <sys/ioctl.h>
#include <netinet/in.h>

#include <deque>

typedef unsigned char u8;
typedef unsigned int u32;
typedef unsigned long long u64;
typedef signed   long long s64;

/*  8-byte CIP (Common Isochronous Packet) header */
struct CIP_header {
	u8 b[8];
};

static void fill_mpeg_cip_header(struct CIP_header *cip, u8 src_node_id, u8 counter)
{
	cip->b[0] = src_node_id;
	cip->b[1] = 0x06;
	cip->b[2] = 0xC4;
	cip->b[3] = counter;

	cip->b[4] = 0xA0;
	cip->b[5] = 0x80; // "time-shifted" flag; also try 0x00
	cip->b[6] = 0x00;
	cip->b[7] = 0x00;
}

/* MPEG-2 TS timestamp */
typedef u32 mpeg_ts_t;

static inline u32 mpeg_ts_offset(mpeg_ts_t t) { return t & 0xfff; }
static inline u32 mpeg_ts_count(mpeg_ts_t t) { return (t>>12) & 0x1fff; }
static inline mpeg_ts_t make_mpeg_ts(u32 count, u32 offset)
{
	return ((count&0x1fff) <<12) | (offset & 0xfff);
}


/* MPEG-2 TSP packet (timestamp plus TS packet) */
struct TSP_packet {
	mpeg_ts_t ts;
	unsigned char data[188];
};

// one ISO cycle
struct buf_cycle {
	struct CIP_header header;
	struct TSP_packet packet[3]; // up to three TSP packets
};

// 188-byte MPEG-2 TS packet
struct mpeg2_ts {
	u8 ts_header[4];
	u8 adapt_len;
	u8 adapt_flags;
	u8 pcr[6];
	u8 data[176];
};

u8 ts_get_pid(struct mpeg2_ts *ts)
{
	return ((ts->ts_header[1]<<8)+ts->ts_header[2]) & 0x1fff;
}

// returns the PCR clock, in units of 1 / 27MHz
u64 ts_get_pcr(struct mpeg2_ts *ts)
{
	u64 pcr;

	pcr = ts->pcr[0] << 25;
	pcr += ts->pcr[1] << 17;
	pcr += ts->pcr[2] << 9;
	pcr += ts->pcr[3] << 1;
	pcr += (ts->pcr[4] & 0x80) >> 7;
	pcr *= 300;
	pcr += (ts->pcr[4] & 0x1) << 8;
	pcr += ts->pcr[5];

	return pcr;
}

bool ts_has_pcr(struct mpeg2_ts *ts, int pid)
{
	if( (pid == -1) ||
	    (pid == ts_get_pid(ts)) ) {
	
		
		if( (ts->ts_header[3] & 0x20) // adaptation field present
		    && (ts->adapt_len > 0)
		    && (ts->adapt_flags & 0x10) ) {
			return true;
		}
	}

	return false;
}





class TSBuffer {
private:

	// PARAMETERS

	// max # of packets to look ahead for PCRs
	// reasonable values: 1000 - 10000
	static const unsigned int MAX_PCR_LOOKAHEAD = 20000;

	// # of PCRs to average over when estimating bitrate
	// reasonable values: 1-100
	static const unsigned int PCR_SMOOTH_INTERVAL = 2;

	// approximate # of ISO cycles transmission delay
	// valid range is 0-10; good values are 5-15
	static const unsigned int SYT_OFFSET = 7;

	// leave this off for now; I don't think it's needed with the new algorithm
	static const bool ENABLE_PCR_DRIFT_CORRECTION = false;

	// # of seconds between PCR bitrate drift checks
	// reasonable values: 1-5
	static const unsigned int PCR_DRIFT_INTERVAL = 1;


	// DATA MEMBERS

	// queue of TS packets waiting to be sent
	std::deque<struct mpeg2_ts*> ts_queue;

	// input file descriptor
	int ts_fd;

	// PCR state machine
	u64 last_pcr;  // last PCR seen
	
	u64 pcr_drift_ref;     // PCR from which to base drift calculations
	u32 pcr_drift_cycles;  // how many cycles have passed since pcr_drift_ref was set
	u32 packets_since_last_pcr;

	u64 delta_pcr_per_packet;

	// packetization state machine
	// num/denom algorithm for determining # of TS packets to send out in each ISO cycle
	u64 tsp_accum;
	u64 tsp_whole;
	u64 tsp_num;
	u64 tsp_denom;
	
	int selected_pid;

	// ISO continuity counter
	u32 iso_counter;

	// read one MPEG-2 TS packet from the input fd
	// and stick it on the end of ts_queue
	void read_ts();

	// read packets into ts_queue until we find one with a PCR
	void read_to_next_pcr();

	// refill the queue and update timestamper state
	void refill();

public:
	TSBuffer(int fd);
	
	void init( int pid = 17 );

	// output one ISO cycle's worth of packets
	// returns the total length of the ISO data
	u32 send_iso_cycle(struct buf_cycle *cycle, u32 iso_cycle, u8 src_node_id);
		
	void setPID(int pid)
	{
		selected_pid = pid;
	}
};

TSBuffer::TSBuffer(int fd)
	: ts_fd(fd),
	  last_pcr(0),
	  pcr_drift_ref(0),
	  pcr_drift_cycles(0),
	  tsp_accum(0),
	  iso_counter(0),
	  selected_pid(-1)
{ }


void TSBuffer::init( int pid )
{
	selected_pid = pid;
	
	// skip ahead to the first PCR
	read_to_next_pcr();
	last_pcr = ts_get_pcr(ts_queue.back());
	
	// dump the useless packets that precede the first PCR
	while(!ts_queue.empty()) {
		delete ts_queue.front();
		ts_queue.pop_front();
	}

	refill();
}


void TSBuffer::read_ts()
{
	struct mpeg2_ts *new_ts = new struct mpeg2_ts;
	char  *ts = (char*) new_ts;
	ssize_t acc = sizeof(struct mpeg2_ts);
	ssize_t ret;

	do {
		ret = read(ts_fd, ts, 2);
		if (ret == 0) {
			fprintf(stderr, "end of file reached\n");
			exit(0);
		} else if (ret < 0) {
			perror("read_ts");
			exit(-1);
		}
	} while (ts[0] != 0x47);
	acc -= 2;
	ts += 2;
	do {
		ret = read(ts_fd, ts, acc);
		if(ret > 0) {
			acc -= ret;
			ts += ret;
		} else if (ret == 0) {
			fprintf(stderr, "end of file reached\n");
			exit(0);
		} else {
			perror("read_ts");
			exit(-1);
		}
	} while (acc > 0);

	ts_queue.push_back(new_ts);
}

void TSBuffer::read_to_next_pcr()
{
	do {
		if(ts_queue.size() > MAX_PCR_LOOKAHEAD) {
			fprintf(stderr, "couldn't find a PCR within %d packets; giving up\n", MAX_PCR_LOOKAHEAD);
			fprintf(stderr, "(try reducing PCR_SMOOTH_INTERVAL or increase MAX_PCR_LOOKAHEAD\n");
			exit(-1);
		}

		read_ts();

	} while( ! ts_has_pcr(ts_queue.back(), selected_pid ) );
}

void TSBuffer::refill()
{
	for(unsigned int i = 0; i < PCR_SMOOTH_INTERVAL; i++)
		read_to_next_pcr();

	u32 n_packets = ts_queue.size();

	u64 pcr = ts_get_pcr(ts_queue.back());

	if(pcr_drift_ref == 0) {
		// set up a PCR drift calculation
		pcr_drift_ref = pcr;
		pcr_drift_cycles = 0;
	}

	u64 delta_pcr = pcr - last_pcr;

	delta_pcr_per_packet = delta_pcr / n_packets;

	// Calculate the TSP packetization rate

	/* 
	   This is an *exact* calculation! We want to send n_packets packets
	   in the period of time covered by delta_pcr. The packet transmission
	   rate should therefore be:

	            (n_packets / delta_pcr) * (27,000,000 PCRs/sec)

	   But what we really want is the packet transmission rate *per ISO cycle*,
	   not per second. So, divide by 8000 ISO cycles/sec:

	            (n_packets / delta_pcr) * (27,000,000 / sec) / (8000 cycles /sec)

	   And then something magic happens: 27,000,000 / 8,000 = 3,375 exactly!

	   So the *exact* transmission rate is:

	            (n_packets / delta_pcr) * (3,375)        (per ISO cycle)

	   We use a standard numerator/denominator algorithm to achieve this.
           
	 */

	u64 num = n_packets * 3375;
	u64 denom = delta_pcr;

	tsp_whole = num / denom;
	tsp_num = num % denom;
	tsp_denom = denom;

	/* note: We don't reset tsp_accum to zero. This should improve our accuracy,
	   as long as the transmission rate stays fairly constant. */

	if(1) {
		// for my SD streams: 1 90/2981 is best
		fprintf(stderr, "PCR (PID %d) after %d packets %llu delta = %llu    TSP wh %llu num %llu den %llu\n", 
			ts_get_pid(ts_queue.back()), n_packets, pcr, delta_pcr,
			tsp_whole, tsp_num, tsp_denom);
	}

	last_pcr = pcr;
	packets_since_last_pcr = 0;
}

u32 TSBuffer::send_iso_cycle(struct buf_cycle *cycle, u32 iso_cycle, u8 src_node_id)
{
	// choose # of tsps by num/denom algorithm
	unsigned int n_tsps = tsp_whole;

	if(tsp_accum > (tsp_denom - tsp_num)) {
		n_tsps += 1;
		tsp_accum -= (tsp_denom - tsp_num);
	} else {
		tsp_accum += tsp_num;
	}

	if(pcr_drift_ref != 0) {
		pcr_drift_cycles++;
		if(pcr_drift_cycles % (PCR_DRIFT_INTERVAL*8000) == 0) {

			// time to check for PCR drift

			// estimate the PCR that would correspond to *this* packet, if it had a PCR
			u64 cur_pcr = last_pcr + ((u64) packets_since_last_pcr) * delta_pcr_per_packet;


			// compare cur_pcr to pcr_drift_ref + (1/27MHz) * seconds_elapsed_since_pcr_drift_ref

			s64 drift = (cur_pcr - pcr_drift_ref) - (((s64)27000000) * (pcr_drift_cycles/8000));

			fprintf(stderr, "PCR drift: %lld after %u seconds\n", 
				drift, pcr_drift_cycles/8000);

			if(ENABLE_PCR_DRIFT_CORRECTION) {
				if(pcr_drift_cycles % (5*PCR_DRIFT_INTERVAL*8000) == 0) {
					fprintf(stderr, "applying PCR correction of %lld\n", -drift);
					
				        // apply the drift correction
					last_pcr -= drift;
					pcr_drift_ref = 0;
				}
			}
		}
	}

	while(n_tsps > ts_queue.size())
		read_ts();

	// write the CIP header
	fill_mpeg_cip_header(&cycle->header, src_node_id, iso_counter);
	
	for(unsigned int i = 0; i < n_tsps; i++) {
		memcpy((char*) &cycle->packet[i].data[0], (char*) ts_queue.front(), sizeof(struct mpeg2_ts));

		delete ts_queue.front();
		ts_queue.pop_front();

		// set timestamp to iso_cycle + SYT_OFFSET + 1000 offsets per TSP
		// (since at most 3 TSP per packet; this will ensure monotonically
		// increasing timestamps, spaced out semi-regularly)
		
		u32 cycle_count = (iso_cycle + SYT_OFFSET) % 8000;
		
		cycle->packet[i].ts = htonl(make_mpeg_ts(cycle_count, 1000 * i));

		packets_since_last_pcr += 1;
	}
	
	if(ts_queue.empty())
		refill();

	// advance continuity counter by 8 per TSP in this cycle
	iso_counter += 8 * n_tsps;
	
	return sizeof(struct CIP_header) + n_tsps * sizeof(struct TSP_packet);
}

// set up packet smoothing buffer
static TSBuffer buffer(0); // input from stdin

static int xmit_packet(raw1394handle_t handle, unsigned char *data,
		       unsigned int *len, unsigned char *tag,
		       unsigned char *sy, unsigned int cycle,
		       unsigned int dropped)
{
	*len = buffer.send_iso_cycle( (struct buf_cycle*) data, cycle,
					raw1394_get_local_id(handle) );
	*tag = 1;
	*sy = 0;
}


int main(int argc, char *argv[])
{
	raw1394handle_t handle;

	handle = raw1394_new_handle();
	if(!handle) {
		perror("raw1394_new_handle");
		return -1;
	}

	do {
		int which_port = 0;
                if (raw1394_get_port_info(handle, NULL, 0) <= which_port) {
                        fprintf(stderr, "Port %d does not exist.\n",
                                which_port);
			return 1;
                }
		
                raw1394_set_port(handle, which_port);
        } while (errno == ESTALE);

	if(errno) {
		perror("raw1394_set_port");
		return 1;
	}

	if (argc > 1)
		buffer.init( atoi(argv[1]) );
	else
		buffer.init();
	
	/*
	buf_packets = 8000;
	max_packet_size = 584;
	channel = 63;
	speed = RAW1394_ISO_SPEED_200;
	irq_interval = -1;
	*/
	
	if(raw1394_iso_xmit_init( handle, 
			xmit_packet, 
			8000, 
			584, 
			63, 
			RAW1394_ISO_SPEED_200, 
			-1 )) {
		perror("raw1394_iso_xmit_start");
		return 1;
	}
	
	if(raw1394_iso_xmit_start(handle, -1, -1)) {
		perror("raw1394_iso_xmit_start");
		return 1;
	}

	while(1) {
		if(raw1394_loop_iterate(handle)) {
			perror("raw1394_loop_iterate");
			return 1;
		}
	}
	
	return 0;
}

--WIyZ46R2i8wDzkSu--



