// Project1_Registry.sol
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/access/Ownable.sol";

contract TidalRegistry is Ownable {
    enum WaveStatus { NonExistent, Active, Closed, Finalized }

    struct WaveMetadata {
        uint256 id;
        uint256 startTime;
        uint256 endTime;
        WaveStatus status;
    }

    mapping(uint256 => WaveMetadata) public waveRegistry;
    uint256 public waveCounter;

    event WaveLaunched(uint256 id, uint256 duration);
    event WaveFinalized(uint256 id);

    constructor() Ownable(msg.sender) {}

    /**
     * @dev Initializes a new Wave.
     * @param _duration The length of the funding window in seconds.
     */
    function launchWave(uint256 _duration) external onlyOwner {
        waveCounter++;
        waveRegistry[waveCounter] = WaveMetadata({
            id: waveCounter,
            startTime: block.timestamp,
            endTime: block.timestamp + _duration,
            status: WaveStatus.Active
        });
        emit WaveLaunched(waveCounter, _duration);
    }

    /**
     * @dev Finalizes a Wave. Can only be called after the endTime has passed.
     * @param _id The ID of the Wave to finalize.
     */
    function finalizeWave(uint256 _id) external onlyOwner {
        WaveMetadata storage w = waveRegistry[_id];
        require(w.status != WaveStatus.NonExistent, "Wave does not exist");
        require(w.status != WaveStatus.Finalized, "Wave already finalized");
        require(block.timestamp > w.endTime, "Wave duration has not expired");

        w.status = WaveStatus.Finalized;
        emit WaveFinalized(_id);
    }

    /**
     * @dev Checks the current status of a Wave.
     * @param _id The ID of the Wave to check.
     * @return The current WaveStatus.
     */
    function checkWaveStatus(uint256 _id) public view returns (WaveStatus) {
        WaveMetadata memory w = waveRegistry[_id];
        if (w.status == WaveStatus.Active && block.timestamp > w.endTime) {
            return WaveStatus.Closed;
        }
        return w.status;
    }
}
